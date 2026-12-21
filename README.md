# Haimana Radio Chat — Client Desktop & Installer Windows (v1.1 FINAL)

Proiect complet pentru compilarea aplicației desktop Windows (`HaimanaRadioChat.exe`) și a executabilului de instalare (`HaimanaRadioChat_Setup.exe`), cu **HTTPS ca conexiune principală** și **HTTP ca variantă secundară automată**.

**Informații incluse:**
> Aplicatie creata si dezvoltata de GOP Ovidiu in Decembrie 2026, Telefon de contact si WhatsApp +40 766 517 650.

## Ordinea de conectare (HTTPS → HTTP)
1. `https://haimanaradio.go.ro/`
2. `https://haimanaradio.go.ro:3080/`
3. `https://haimanaradio.home.ro/`
4. `https://haimanaradio.home.ro:3080/`
5. `http://haimanaradio.go.ro:3080/` *(variantă secundară HTTP)*
6. `http://haimanaradio.home.ro:3080/` *(variantă secundară HTTP)*

## Compilare automată pe GitHub (Recomandat)
1. Creează un repository nou pe GitHub (ex. `haimana-radio-chat-windows`).
2. Dezarhivează ZIP-ul și urcă toate fișierele (asigură-te că există și `.github/workflows/build-windows-installer.yml`).
3. Intră în tab-ul **Actions** → **Build Haimana Radio Chat Windows Installer** → **Run workflow**.
4. Când apare bifa verde ✅, intră pe rulare și descarcă **HaimanaRadioChat-Windows-Setup** din **Artifacts** (conține atât `HaimanaRadioChat_Setup.exe`, cât și `HaimanaRadioChat.exe`).
