# Automated Web Application Deployment using Jenkins CI/CD and Terraform on AWS

**Student:** Rutuja Waghchoure  
**PRN:** 202301070180

This mini-project demonstrates a static HTML application deployed to Nginx on an Ubuntu EC2 instance through a Jenkins Declarative Pipeline, with Terraform separately provisioning an Amazon S3 bucket and enabling versioning.

## Repository structure

```
jenkins-terraform-mini-project/
├── index.html
├── Jenkinsfile
├── terraform/
│   └── main.tf
└── README.md
```

## Jenkins job: WebApp-CI-CD

Create a Jenkins **Pipeline** job named `WebApp-CI-CD`. Configure Pipeline script from SCM, choose Git, enter this repository URL, and set the script path to `jenkins-terraform-cicd/Jenkinsfile`.

The pipeline has four stages:
1. **Checkout** – `checkout scm` retrieves the source.
2. **Build** – verifies `index.html`, creates `build/`, and copies the page.
3. **Test** – verifies the output file is non-empty and contains `Automated Deployment Successful!`.
4. **Deploy** – installs the page at `/var/www/html/index.html` and reloads Nginx.

The Jenkins agent must be on the EC2 host that serves Nginx, or the Deploy stage must be adapted for remote deployment. Give the Jenkins agent only the required permission to install the file and reload Nginx; do not grant unrestricted sudo access.

## EC2 preparation

Use an Ubuntu EC2 instance and install Jenkins, a compatible Java runtime, Git and Nginx. Start and enable Jenkins and Nginx. Configure security-group inbound rules:
- SSH (22): your trusted IP only.
- Jenkins (8080): restrict to your trusted IP/VPN.
- HTTP (80): open only if the website should be publicly reachable.

After a successful Jenkins build, browse to `http://YOUR_EC2_PUBLIC_IPV4/`.

## Terraform: S3 bucket and versioning

Terraform configuration is in `terraform/main.tf`. It uses AWS region **ap-southeast-2 (Asia Pacific – Sydney)** and the Random provider to generate a unique suffix for the bucket name. It creates an S3 bucket and enables bucket versioning.

Run from the terraform directory:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan before approving. Do not copy the example bucket name from another student's report: Terraform generates a unique name for your deployment. The configuration keeps the bucket private.

To remove lab resources after verification:

```bash
terraform destroy
```

Review the destroy plan before confirming.

## Results and evidence to capture

After you personally run the project, capture:
1. AWS EC2 instance details.
2. Jenkins dashboard and the `WebApp-CI-CD` job.
3. Jenkins Pipeline Stage View.
4. Console Output showing the final `Finished: SUCCESS`.
5. The deployed page in a browser using your EC2 public IPv4.
6. Terraform init/validate/plan/apply output.
7. GitHub repository file list.
8. S3 bucket properties showing versioning enabled.
9. Jenkins built-in node/agent status.

**Do not claim a successful build, public website, created S3 bucket, or screenshots until you have run and verified them in your own AWS/Jenkins account.**

## Conclusion

The project is designed to demonstrate source checkout, build preparation, validation and Nginx deployment through Jenkins, alongside independent S3 infrastructure provisioning and versioning through Terraform.

## Future scope

- Configure a GitHub webhook to trigger builds on code changes.
- Add automated tests and code-quality checks.
- Use a dedicated Jenkins agent instead of the built-in node.
- Apply least-privilege IAM permissions.
- Store Terraform state remotely with locking.
- Extend the pipeline to build and deploy a container image.

**Project owner:** Rutuja Waghchoure  
**PRN:** 202301070180  
**AWS region configured:** ap-southeast-2 (Sydney)
