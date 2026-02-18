# Terraform Workspace with static website on S3 Project

This project demonstrates how to use **Terraform Workspaces** to manage multi-environment deployments (Dev, Stage, Prod) and host a **static website** on **AWS S3**.

---

## 🧭 Overview

Terraform Workspaces allow us to manage multiple environments using the same configuration.  
In this project, each environment creates its own S3 bucket and hosts a unique static website.

### Example Bucket Names

- `Joebaho-dev-terraform-workspace-site`
- `Joebaho-stage-terraform-workspace-site`
- `Joebaho-prod-terraform-workspace-site`

Each environment has a distinct `index.html` file to identify which workspace is currently active.

---

## ⚙️ Project Structure

```

WORKSPACE-TF-S3/
│
└── index/
│     ├── dev/
│          └──  index.html
│     ├── stage/
│          └──  index.html        
│     ├── prod/
│          └──  index.html
│     └── error.html
└── scripts/
│     ├── create.sh
│     └── delete.sh
└── terraform/
├     ├── main.tf        
├     ├── providers.tf     
├     └──outputs.tf       
├
└── README.md

```

---

## 🧑‍💻 Prerequisites

Make sure you have:

- **AWS CLI** installed and configured with an IAM user having S3 full access.
- **Terraform CLI** installed (v1.3+ recommended).

---

## 🚀 How to Run

Clone the repository and navigate into the project folder:

```bash
git clone https://github.com/Joebaho/WORKSPACE-TF-S3.git
cd WORKSPACE-TF-S3
````

Make the shell script executable and run it:

```bash
cd scripts
chmod u+x create.sh
./create.sh
```

This script will:

* Create Terraform workspaces (`dev`, `stage`, `prod`)
* Deploy a static website to AWS S3 for each workspace
* Output the S3 website URLs

You can open the generated URLs in your browser to view the website for each environment.

---

## 🧹 Clean Up

After testing, destroy all resources to avoid unnecessary AWS costs:

```bash
cd scripts
chmod u+x delete.sh
./delete.sh
```

This will delete:

* All created S3 buckets
* Uploaded website files
* Associated Terraform workspaces

---

## 🏁 Conclusion

This project is a simple and practical way to understand how Terraform manages **multi-environment deployments** using **Workspaces**.
It’s an ideal starting point for beginners exploring IaC, AWS S3 automation, or multi-env pipelines.

---

## 👨‍💻 Author

**Joseph Mbatchou**
• DevOps / Cloud / Platform  Engineer   • Content Creator

## 🔗 Connect With Me

🌐 Website: [https://platform.joebahocloud.com](https://platform.joebahocloud.com)
💼 LinkedIn: [https://www.linkedin.com/in/josephmbatchou/](https://www.linkedin.com/in/josephmbatchou/)
🐦 X/Twitter: [https://www.twitter.com/Joebaho237](https://www.twitter.com/Joebaho237)
▶️ YouTube: [https://www.youtube.com/@josephmbatchou5596](https://www.youtube.com/@josephmbatchou5596)
🔗 Github: [https://github.com/Joebaho](https://github.com/Joebaho)
📦 Dockerhub: [https://hub.docker.com/u/joebaho2](https://hub.docker.com/u/joebaho2)

---

## 📄 License

This project is open-source and available under the **MIT License**.