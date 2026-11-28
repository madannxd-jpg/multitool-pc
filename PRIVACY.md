# 🔒 Privacy Policy

**Last Updated:** November 28, 2026  
**Project:** Multitool DC (Universal Edition)  
**Repository:** [github.com/madannxd-jpg/multitool-pc](https://github.com/madannxd-jpg/multitool-pc)

---

## 1. Overview
At **Multitool DC**, we respect your privacy and believe in total transparency. This Privacy Policy explains how information is handled when you use the Software.

---

## 2. Zero Server-Side Logging of Credentials
- **Local Storage Only:** All your sensitive operational data—including Discord account tokens, account credentials (`email:pass:token`), proxies, and server invite links—are stored **exclusively on your local machine** within your local directory (`input/tokens.txt`, `input/proxies.txt`, `input/config.json`).
- **No Token Harvesting:** The Software **NEVER** sends, logs, uploads, or transmits your tokens, passwords, emails, or 2FA keys to our servers, webhooks, or third-party storage. All Discord API requests are dispatched directly from your device (or through your configured proxies) to official Discord endpoints.

---

## 3. Data Transmitted to License Server
To prevent piracy and enforce authorized usage, the Software connects to our authentication server during startup. The data exchanged is strictly minimal:
- **License Key:** The activation key entered by the user (`MT-XXXX-YYYY-ZZZZ`).
- **Hardware Identifier (HWID):** An anonymized, one-way cryptographic hash of your system hardware (e.g., CPU/Motherboard/OS identifiers) to lock the license to your device.
- **No Personal Identifiers:** We do NOT collect your real name, IP addresses for tracking, browsing history, or system files.

---

## 4. Third-Party Services
When utilizing optional features within Multitool DC:
- **Discord API:** Communications with `discord.com/api` are direct from your local IP or configured proxy. Discord's own Privacy Policy governs data processed on their platform.
- **Captcha Solving Services:** If you configure an external Captcha API key (such as KeyLol or CapSolver), only the necessary captcha parameters (site key, challenge payload) are forwarded to the solver service to solve the captcha challenge. Your credentials and tokens are never sent to the solver.
- **Proxies:** If you configure proxies in `input/proxies.txt`, outbound HTTP/HTTPS traffic is routed through your selected proxy servers.

---

## 5. Data Retention & User Control
- Because your credentials, configuration files, and tokens reside solely on your device, **you have 100% control over your data**.
- You may delete all local records, configuration files, and stored tokens at any time simply by deleting the `input/` folder or removing the software installation directory (`~/multitool` on Linux/Termux, or `Desktop\multitool` on Windows).

---

## 6. Security
We implement strict precautions to secure the software ecosystem:
- Server-side runtime payloads and communications are encrypted in transit via standard TLS/HTTPS protocols.
- We do not store unencrypted session logs on remote servers.

---

## 7. Changes to this Privacy Policy
We may update our Privacy Policy periodically to reflect changes in software features or legal requirements. Updates will be published directly in this repository.

---

## 8. Contact
If you have questions or concerns regarding this Privacy Policy, please reach out through the official support channel or repository administrator.
