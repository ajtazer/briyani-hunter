# Biryani Hunter 🏹🍛

> An automated, high-impact Bug Bounty & VAPT harness built natively for **Gemini CLI**.

Biryani Hunter is a professional security research workspace that turns the Gemini CLI into an elite penetration tester. It reasons about targets, orchestrates reconnaissance tools, triages findings, and builds exploit chains—all without needing external API keys or complex setups.

---

## ⚡ Quick Start

1. **Clone the repo:**
   ```bash
   git clone https://github.com/ajtazer/biryani-hunter.git
   cd biryani-hunter
   ```

2. **Start Hunting:**
   Just run `gemini` in this folder and use the built-in slash commands:
   ```bash
   /recon target.com      # Full subdomain & asset discovery
   /hunt target.com       # Deep vulnerability probing
   /autopilot target.com  # Autonomous recon-to-report loop
   ```

---

## 🔥 Key Features

- **Native Gemini CLI Integration:** No extra `ANTHROPIC_API_KEY` or complex Python middle-layers. It uses the Gemini CLI engine directly.
- **Expert Hunting Methodology:** Bundled with specialized `SKILL.md` files that guide the agent through IDOR, SSRF, XSS, and complex exploit chaining.
- **Tool Orchestration:** Automatically runs and interprets output from `subfinder`, `httpx`, `nuclei`, `katana`, `ffuf`, and more.
- **7-Question Triage Gate:** Every finding is automatically validated against professional VAPT criteria to eliminate false positives.
- **Smart Recon Mapping:** Organizes all findings into a structured `recon/<target>/` directory for easy review.

---

## 🛠 Commands

| Command | Description |
| :--- | :--- |
| `/recon <target>` | Maps the attack surface, resolves live hosts, and crawls for interesting URLs. |
| `/hunt <target>` | Analyzes recon data and starts targeted testing for high-impact vulns. |
| `/autopilot <target>` | Full autonomous mode: Recon -> Hunt -> Triage -> Draft Report. |
| `/triage <finding>` | Manually run the 7-Question Gate on a specific tool output. |
| `/report <target>` | Generates a professional, impact-focused VAPT report for validated findings. |

---

## 🤝 Credits & Inspiration

This project is a Gemini-native adaptation of the excellent [**claude-bug-bounty**](https://github.com/shuvonsec/claude-bug-bounty) by **shuvonsec**. It has been refactored and optimized to run as a first-class citizen within the Gemini CLI ecosystem.

---

### 🍱 Signature

Made with ❤️ from **tazer** at 1:47 AM in the **Biryani Continent**. 🍛
