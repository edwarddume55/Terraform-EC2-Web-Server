# Terraform EC2 Web Server

This project uses **Terraform** to provision an AWS EC2 instance and configure it as a simple web server running **Apache**.

---

## Features
- Infrastructure as Code (IaC) with Terraform  
- AWS EC2 instance creation  
- Security group with HTTP (80) and SSH (22) access  
- Automated Apache installation via **User Data script**  
- Simple "Hello from Terraform" webpage  

---

## Project Structure
- `main.tf` → Terraform configuration file  
- `variables.tf` → Input variables (key pair, region, etc.)  
- `outputs.tf` → Outputs (public IP, web URL)  
- `user-data.sh` → Bootstraps Apache web server  

---

## Prerequisites
- AWS account with programmatic access (Access Key + Secret Key)  
- Terraform v1.0+ installed  
- An existing **EC2 key pair** in AWS (to SSH into the instance)  

---

## Usage

1. **Clone this repository**
   ```bash
   git clone https://github.com/edwarddume55/Terraform-EC2-Web-Server.git
   cd Terraform-EC2-Web-Server

2. **Initialize Terraform**
    ```bash
    terraform init

3. **Validate configuration**

    ```bash
    terraform validate

4. **Plan infrastructure**
    ```bash
    terraform plan

5. **Apply configuration**
    ```bash
    terraform apply -auto-approve

## Accessing the Web Server
    Once applied, Terraform outputs the Public IP and DNS of your EC2 instance.
    Open it in your browser:
    http://<EC2-Public-IP>

    You should see:
    Hello from Terraform EC2 Web Server!

## SSH Access
    ```bash
    ssh -i terraform-key.pem ec2-user@<EC2-Public-IP>

## Cleanup
To avoid AWS costs, destroy the infrastructure when done:
```bash
terraform destroy -auto-approve

## Notes
If using Amazon Linux 2023, Apache package is httpd
If using Ubuntu, replace with apt-get install -y apache2 in the user data script


##  Contact

-  [Email](mailto:edwarddume55@gmail.com)  
-  [LinkedIn](https://www.linkedin.com/in/edward-dume)  
-  [GitHub](https://github.com/edwarddume55)  
