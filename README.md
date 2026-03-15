cat <<'EOF' > README.md
# ☁️ Azure Self-Healing Web Infrastructure
![Azure](https://img.shields.io/badge/azure-%230072C6.svg?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Nginx](https://img.shields.io/badge/nginx-%23009639.svg?style=for-the-badge&logo=nginx&logoColor=white)
![Linux](https://img.shields.io/badge/linux-%23FCC624.svg?style=for-the-badge&logo=linux&logoColor=black)

## 🌟 Project Highlights
A production-ready, high-availability web cluster featuring:
* **Load Balancing:** Traffic distribution via Azure Standard Load Balancer.
* **Auto-Scaling:** Horizontal scaling using Virtual Machine Scale Sets (VMSS).
* **Self-Healing:** Automated failure detection and instance replacement.

## 🛠️ Implementation Details
This environment was built using the Azure CLI. I implemented a **Self-Healing Policy** that monitors the health of port 80; if an instance fails, Azure automatically recreates it without manual intervention.

## 🚀 Usage
1. Clone the repository.
2. Run the deployment script: `bash scripts/deploy.sh`
3. Access the Load Balancer Public IP to see the live portal.

---
**Developed by Judith Igboabuchukwu**
EOF
