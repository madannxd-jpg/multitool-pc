# ⚡ Multitool DC (Universal Edition)

High-performance, multithreaded Discord Multi-Tool supporting **Windows PC**, **Android (Termux)**, and **Linux**. Features automatic onboarding & rules bypass, server booster, account checker, token sorter, and anti-tamper licensing.

---

## 🚀 1-Line Quick Installation (No File Sharing Needed!)

### 🪟 1. Windows PC (PowerShell)
Open **PowerShell** and run this single command:
```powershell
irm https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.ps1 | iex
```
* Automatically sets up `Desktop\multitool`, configures input files, and launches `multitool.exe`!

---

### 📱 2. Android (Termux)
Open **Termux** on your phone and run:
```bash
curl -sL https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.sh | bash
```
* Installs dependencies, creates `~/multitool/input/tokens.txt`, and enables the global command `multitool`.

---

### 🐧 3. Linux (Desktop / VPS / Server)
Open terminal and run:
```bash
curl -sL https://raw.githubusercontent.com/madannxd-jpg/multitool-pc/main/install.sh | bash
```

---

## ⚠️ Important Token Guidelines (Batches of 10)
> [!IMPORTANT]
> - **Only use 10 tokens at a time** when joining a server.
> - Always run joins in **batches of 10** rather than loading all your tokens at once.
> - When the 10 accounts finish joining, replace `input/tokens.txt` with the next 10 tokens and run again.
> - Batching protects your accounts from mass-join rate limits and Discord security flags.

---

## 📋 Features
1. **Server Joiner**:
   - High-speed direct API joins (~0.2s).
   - Automatic server onboarding questionnaire bypass & member verification rules acceptance.
   - Pre-join server membership check (skips accounts already in the server).
   - Automated captcha solving fallback.
   - Safety limit: 2 joins per 24 hours (Bypassable for Admin/VIP licenses).

2. **Server Booster**:
   - Joins tokens to the server and applies available Nitro boosts.

3. **Account Checker**:
   - Valid vs Dead tokens (401/403).
   - Phone locked (quarantine code 40002).
   - Nitro status, available boost slots, 2FA status.

4. **Add / Paste Tokens**:
   - Auto-verify tokens via Discord API and replace `input/tokens.txt` with only working accounts.

5. **Token Sorter**:
   - Cleans `input/tokens.txt` keeping only valid active accounts.
   - Moves dead and locked tokens into `input/invalidtoken.txt`.

6. **Set Captcha API Key**:
   - Configure KeyLol captcha API key directly from CLI without opening JSON files manually.

7. **Add / Paste Proxies**:
   - Paste proxies in bulk (auto-converts `ip:port:user:pass` to standard format, deduplicates, and replaces `input/proxies.txt`).

---

## 🔑 License Activation
On first launch, enter your License Key (`MT-XXXX-YYYY-ZZZZ`) provided by the administrator. The license binds to your device hardware and saves locally so you only enter it once.


---

## 📜 Legal, Terms & Privacy
- **Terms of Service**: [TERMS.md](TERMS.md)
- **Privacy Policy**: [PRIVACY.md](PRIVACY.md)
