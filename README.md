\# 🚀 Tomcat Dockerized Application



This project demonstrates how to containerize a Java web application (`.war`) using Docker and deploy it with Apache Tomcat.



\---



\## 📌 Project Overview



\* Containerized a Java web application using Docker

\* Used Apache Tomcat as the application server

\* Built a custom Docker image

\* Ran the application inside a container

\* Exposed the application via browser



\---



\## 🧱 Tech Stack



\* Docker

\* Apache Tomcat 9

\* Java (WAR-based application)



\---



\## 📁 Project Structure



```

tomcat-docker-app/

│

├── Dockerfile

├── app.war

└── README.md

```



\---



\## 🐳 Dockerfile



```Dockerfile

FROM tomcat:9



\# Remove default web applications

RUN rm -rf /usr/local/tomcat/webapps/\*



\# Copy WAR file into Tomcat

COPY app.war /usr/local/tomcat/webapps/



\# Expose Tomcat port

EXPOSE 8080

```



\---



\## ⚙️ Build Docker Image



```bash

docker build -t my-tomcat-app .

```



\---



\## ▶️ Run Container



```bash

docker run -d -p 8080:8080 --name tomcat-container my-tomcat-app

```



\---



\## 🌐 Access Application



Open in browser:



```

http://localhost:8080/app

```



> If WAR file is renamed to `ROOT.war`, access directly:



```

http://localhost:8080

```



\---



\## 📦 Push Image to Docker Hub



```bash

docker tag my-tomcat-app <your-dockerhub-username>/my-tomcat-app:latest

docker push <your-dockerhub-username>/my-tomcat-app:latest

```



\---



\## 🛠️ Useful Commands



\### List containers



```bash

docker ps

```



\### Stop container



```bash

docker stop tomcat-container

```



\### Remove container



```bash

docker rm tomcat-container

```



\### Remove image



```bash

docker rmi my-tomcat-app

```



\---



\## ⚠️ Common Issues



\### ❌ 404 Error



\* Check WAR file name

\* Access correct context path (`/app`)



\### ❌ Port already in use



\* Use different port:



```bash

docker run -d -p 9090:8080 my-tomcat-app

```



\---



\## 🎯 Learning Outcomes



\* Understanding Docker image creation

\* Running containers with port mapping

\* Deploying Java applications using Tomcat

\* Debugging containerized applications



\---



\## 📌 Future Enhancements



\* Integrate with CI/CD (Jenkins)

\* Deploy to AWS ECS / EKS

\* Add database container (MySQL)

\* Use Docker Compose for multi-container setup



\---



\## 👨‍💻 Author



Arunkumar



\---



