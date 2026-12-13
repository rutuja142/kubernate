# Automated Web Application Deployment using Jenkins CI/CD and Terraform on AWS

**Student:** Rutuja Waghchoure  
**PRN:** 202301070180  
**Programme:** B.Tech – Electronics & Telecommunication Engineering

This project contains:
- A static HTML web page served by Nginx.
- A Jenkins Declarative Pipeline with Checkout, Build, Test and Deploy stages.
- Terraform configuration to create an Amazon S3 bucket and enable bucket versioning.

> Important: The repository contains implementation files and instructions. It does not claim that an AWS deployment has already been run. Add your own Jenkins, EC2, Terraform and browser screenshots after completing the steps.

## Repository structure

```
jenkins-terraform-cicd/
├── index.html
├── Jenkinsfile
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
└── .gitignore
```

## 1. EC2 prerequisites

Launch an Ubuntu EC2 instance. Install Java compatible with your Jenkins release, Jenkins, Git, and Nginx. Start and enable Jenkins and Nginx. Configure security-group inbound rules carefully:
- SSH (22): restrict to your trusted IP.
- Jenkins (8080): restrict to your trusted IP or access through a secure proxy/VPN.
- HTTP (80): allow only if you want the website publicly reachable.

Install Terraform on the instance or on the machine where you will run the Terraform commands.

## 2. Jenkins configuration

1. Push this folder to GitHub.
2. In Jenkins, create a Pipeline job.
3. Configure Pipeline from SCM and select Git.
4. Enter your repository URL and the path to this folder's Jenkinsfile, or create the job with this folder as the repository root.
5. Ensure the Jenkins agent can run the Nginx deployment commands.

For a simple single-instance lab, the Jenkins agent user must have permission to write to `/var/www/html` and reload Nginx. Prefer a narrowly scoped sudoers rule for the required commands rather than granting unrestricted root access. Adapt the Deploy stage if Jenkins runs on a separate machine.

## 3. Run the pipeline

Trigger **Build Now** and inspect the Console Output. The pipeline:
- Checks out the repository.
- Confirms `index.html` exists.
- Copies it into a build directory.
- Checks that the expected success text is present.
- Copies the page to the Nginx web root and reloads Nginx.

Open `http://YOUR_EC2_PUBLIC_IPV4/` only after the pipeline succeeds and the EC2 security group allows HTTP.

## 4. Provision S3 with Terraform

From the `terraform` directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Review the plan before approving the apply. The AWS provider uses the region supplied by the `aws_region` variable (default: `ap-south-1`). Terraform creates a uniquely named bucket and enables versioning.

To remove lab resources when finished:

```bash
terraform destroy
```

Review the destroy plan carefully before confirming.

## Security notes

- Never commit AWS access keys, passwords, private keys, or Terraform state.
- Prefer an EC2 IAM role with only the permissions Terraform needs.
- Keep the S3 bucket private; this configuration does not enable public access.
- Do not expose Jenkins publicly without appropriate access controls.
- Add screenshots from your own account before presenting this as a completed deployment.
