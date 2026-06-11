# network-optimizer
🚀 Boost Termux: Clear caches (npm/pip/apt/Python), flush DNS, test ping/speed, prevent sleep, save logs, keepalive script. Perfect for slow networks &amp; high ping.
Here is a professional README.md file for your network-optimizer repository. You can copy the entire block below and paste it directly into your GitHub repository.

```markdown
# 🚀 Termux Network Optimizer & Cache Cleane

> A powerful bash script that optimizes your mobile network connection, clears temporary cache files, and maintains stable connectivity on Android devices using Termux.

---

## 📱 Features

| Feature | Description |
|:--------|:------------|
| 📦 **Cache Cleaning** | Clears npm, pip, apt, Python caches |
| 🌐 **DNS Flush** | Resets DNS cache for faster resolution |
| 📡 **Speed Test** | Tests ping latency & download speed |
| 🔋 **Wake Lock** | Prevents Termux from sleeping |
| 📝 **Detailed Logging** | Saves logs to Downloads folder |
| ⚡ **TCP Tuning** | Optimizes buffer sizes (if root available) |
| 🔄 **Auto Reconnect** | Keepalive script for stable connection |
---

## 📥 Installation

### One-Line Install (Recommended)

```----
bash
curl -s https://raw.githubusercontent.com/brhanumehari/network-optimizer/main/network_optimizer.sh -o ~/network_optimizer.sh && chmod +x ~/network_optimizer.sh && ./network_optimizer.sh
```
----
Manual Install

```bash
# Clone the repository
git clone https://github.com/brhanumehari/network-optimizer.git

# Navigate to folder
cd network-optimizer

# Make executable
chmod +x network_optimizer.sh

# Run
./network_optimizer.sh
```

Using Git Clone (Full Setup)

```bash
git clone https://github.com/brhanumehari/network-optimizer.git
cd network-optimizer
chmod +x network_optimizer.sh
./network_optimizer.sh
```

---

🚀 Usage

```bash
# Run optimizer
./network_optimizer.sh

# Keep connection alive in background
keepalive &

# View logs
cat ~/storage/downloads/network_optimizer.log

# Add to startup (optional)
echo "./network_optimizer.sh" >> ~/.bashrc
```

---


## 🌐 Network Optimizations

| Optimization | Description |
|--------------|-------------|
| DNS cache flush | Resolves DNS faster<br>Improves browsing speed |
| Mobile data reset | Refreshes connection<br>⚠️ Requires root |
| TCP buffer tuning | Optimizes data flow<br>⚠️ Requires root |
| Ping latency test | Tests response time<br>Uses Cloudflare 1.1.1.1 |
| Download speed test | Measures bandwidth<br>Downloads 1MB test file |
| Public IP detection | Shows your external IP<br>Using ifconfig.me |
------
📋 Requirements
-----
Requirement Status
Termux (from F-Droid)<br> ✅ Required
Storage permission<br> ✅ Granted on first run
Internet connection <br>✅ For network tests
Root access ⚠️ Optional (for full features)<br>

⭐ Support

If you find this tool useful:

· ⭐ Star this repository on GitHub
· 🐛 Report issues to help improve
· 📤 Share with friends who use Termux

-----
BY:ENG-251885 (Brhanu Mehari)
----
· 

