package main

import (
	"io"
	"net/http"
	"net/url"
	"strings"
	"sync"
	"time"

	webview "github.com/webview/webview_go"
)

// Ordinea de prioritate: HTTPS principal (443 si 3080), apoi HTTP ca varianta secundara.
var candidateURLs = []string{
	"https://haimanaradio.go.ro/",
	"https://haimanaradio.go.ro:3080/",
	"https://haimanaradio.home.ro/",
	"https://haimanaradio.home.ro:3080/",
	"http://haimanaradio.go.ro:3080/",
	"http://haimanaradio.home.ro:3080/",
}

const (
	primaryURL = "https://haimanaradio.go.ro/"
	backupURL  = "http://haimanaradio.go.ro:3080/"
)

func normalizeURL(raw string) string {
	s := strings.TrimSpace(raw)
	if s == "" {
		return primaryURL
	}
	if !strings.HasPrefix(s, "http://") && !strings.HasPrefix(s, "https://") {
		s = "https://" + s
	}
	parsed, err := url.Parse(s)
	if err != nil || parsed.Host == "" {
		return primaryURL
	}
	if !strings.HasSuffix(parsed.Path, "/") {
		parsed.Path += "/"
	}
	return parsed.String()
}

func isChatServerAlive(base string) bool {
	client := &http.Client{Timeout: 2500 * time.Millisecond}
	resp, err := client.Get(base + "api/health")
	if err != nil {
		return false
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return false
	}
	body, err := io.ReadAll(io.LimitReader(resp.Body, 4096))
	if err != nil {
		return false
	}
	return strings.Contains(string(body), "Haimana Radio Chat")
}

// Verifica toate adresele in paralel (max ~2.5s) si alege prima varianta functionala
// in ordinea stricta de prioritate (HTTPS inainte de HTTP).
func resolveReachableURL() string {
	results := make([]bool, len(candidateURLs))
	var wg sync.WaitGroup
	for i, raw := range candidateURLs {
		wg.Add(1)
		go func(idx int, u string) {
			defer wg.Done()
			results[idx] = isChatServerAlive(normalizeURL(u))
		}(i, raw)
	}
	wg.Wait()

	for i, ok := range results {
		if ok {
			return normalizeURL(candidateURLs[i])
		}
	}
	return normalizeURL(primaryURL)
}

func main() {
	targetURL := resolveReachableURL()

	w := webview.New(false)
	defer w.Destroy()

	w.SetTitle("Haimana Radio Chat — GOP Ovidiu")
	w.SetSize(1280, 820, webview.HintNone)

	w.Init(`
		window.__HAIMANA_PRIMARY_URL__ = ` + "`" + primaryURL + "`" + `;
		window.__HAIMANA_BACKUP_URL__ = ` + "`" + backupURL + "`" + `;
		window.addEventListener('error', function(ev) {
			if (ev && ev.target && ev.target.tagName === 'IFRAME') return;
		}, true);
	`)
	w.Navigate(targetURL)
	w.Run()
}
