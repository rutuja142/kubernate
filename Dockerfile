FROM nginx:alpine

LABEL maintainer="Rutuja Waghchoure"
LABEL project="Cloud-Native Kubernetes Web Deployment"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
