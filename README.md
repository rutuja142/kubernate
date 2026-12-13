# Cloud-Native Web Application Deployment with Docker and Kubernetes

**Author:** Rutuja Waghchoure  
**Project:** Containerization and Kubernetes Deployment Challenge

## 1. Overview
This project demonstrates how to package a static web application in a Docker image and deploy it on a Kubernetes cluster. Nginx serves the webpage, Kubernetes maintains two replicas, and a NodePort Service exposes the application.

The instructions support a local Docker/Kubernetes setup or an Ubuntu virtual machine on AWS EC2 with K3s. No cloud deployment or public endpoint is claimed until you run the steps yourself.

## 2. Technology Stack
- Docker – builds and runs the application container
- Kubernetes / K3s – manages application deployment and replicas
- Nginx – serves the static webpage
- HTML and CSS – application interface
- Ubuntu / AWS EC2 – optional deployment environment

## 3. Project Structure
```text
kubernate/
├── index.html
├── Dockerfile
├── deployment.yaml
├── service.yaml
├── .dockerignore
└── README.md
```

## 4. Build the Docker Image
Open a terminal in the project directory and run:

```bash
docker build -t rutuja-cnd-web:v1 .
```

Run the container locally to test the webpage:

```bash
docker run --rm -d --name rutuja-web -p 8080:80 rutuja-cnd-web:v1
```

Open http://localhost:8080 in your browser. Stop the test container with:

```bash
docker stop rutuja-web
```

## 5. Make the Image Available to K3s
K3s uses containerd. If you built the image with Docker on the same machine, export and import it into the K3s image store:

```bash
docker save rutuja-cnd-web:v1 -o rutuja-cnd-web.tar
sudo k3s ctr images import rutuja-cnd-web.tar
```

If you are using a different Kubernetes distribution, follow its image-loading procedure or push the image to a container registry and update the image field in deployment.yaml.

## 6. Deploy to Kubernetes
Apply the Deployment and Service:

```bash
sudo kubectl apply -f deployment.yaml
sudo kubectl apply -f service.yaml
```

Check the resources:

```bash
sudo kubectl get deployments
sudo kubectl get pods -o wide
sudo kubectl get services
```

Wait until both pods show Ready before testing the application.

## 7. Access the Application
The Service uses NodePort 30080 and forwards traffic to Nginx on port 80.

- On a local cluster, use the node address and port 30080.
- On an AWS EC2 K3s instance, allow inbound TCP port 30080 in the EC2 Security Group, then open http://YOUR_EC2_PUBLIC_IP:30080.
- Do not use a sample or hard-coded public IP; use the address of the instance you actually deploy.

## 8. Useful Kubernetes Commands
```bash
sudo kubectl describe deployment rutuja-web-deployment
sudo kubectl logs deployment/rutuja-web-deployment
sudo kubectl describe service rutuja-web-service
sudo kubectl delete -f service.yaml
sudo kubectl delete -f deployment.yaml
```

## 9. Expected Configuration
| Component | Configuration |
|---|---|
| Container image | rutuja-cnd-web:v1 |
| Deployment replicas | 2 |
| Container port | 80 |
| Service type | NodePort |
| NodePort | 30080 |

These are the manifest settings, not a claim that the cluster has already been run or verified.

## 10. Learning Outcomes
- Creating a Docker image using a Dockerfile
- Running and testing an Nginx container
- Writing Kubernetes Deployment and Service manifests
- Managing replicas and checking pod health
- Exposing an application with NodePort
- Understanding image availability in the K3s containerd runtime
