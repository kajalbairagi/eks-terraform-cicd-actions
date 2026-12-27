EKS Terraform CI/CD Pipeline using GitHub Actions

Project Overview

This project demonstrates an end-to-end CI/CD pipeline to deploy a Java Spring Boot application on Amazon EKS using Terraform, GitHub Actions, Docker, Amazon ECR, and Kubernetes.

The infrastructure is provisioned using Terraform, and the application is automatically built, tested, containerized, pushed to Amazon ECR, and deployed to an EKS cluster through GitHub Actions.

Architecture

Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions CI/CD Pipeline
    |
    +---- Unit Testing (Maven / JUnit)
    |
    +---- Code Analysis (SonarQube Cloud)
    |
    +---- Terraform Infrastructure
    |         |
    |         v
    |      AWS EKS
    |
    +---- Docker Build
    |
    +---- Push Image to Amazon ECR
    |
    +---- Deploy to Kubernetes
              |
              v
         Amazon EKS Cluster
              |
              v
       Java Spring Boot App
              |
              v
        Kubernetes NodePort
              |
              v
       EC2 Jump Server SSH Tunnel
              |
              v
           Browser

Technologies Used

Technology

Purpose

AWS

Cloud infrastructure

Terraform

Infrastructure as Code

Amazon EKS

Kubernetes cluster

Amazon ECR

Docker image registry

Docker

Application containerization

Kubernetes

Application deployment and service management

GitHub Actions

CI/CD automation

Maven

Java build and dependency management

JUnit

Unit testing

SonarQube Cloud

Code quality analysis

AWS IAM

Access management and permissions

GitHub OIDC

Secure AWS authentication

Project Details

1. Java Spring Boot Application

Created a Java Spring Boot application with the following endpoints:

/ – Returns the application greeting message.

/health – Returns application health status.

Application response:

Hello from Java application running on Amazon EKS!

Health endpoint:

UP

2. Maven Build and Unit Testing

Used Maven to:

Download project dependencies.

Compile Java source code.

Execute JUnit unit tests.

Package the application into a JAR file.

Build command:

cd app
mvn clean package

3. SonarQube Cloud Integration

Integrated SonarQube Cloud into the GitHub Actions workflow for automated source-code quality analysis.

Project:

Organization: kajalbairagi

Project Key: kajalbairagi_eks-terraform-cicd-actions

4. AWS Infrastructure using Terraform

Used Terraform to provision AWS infrastructure required for the EKS deployment.

Infrastructure includes:

VPC

Public and private subnets

Internet Gateway and NAT Gateway

Route tables

Security groups

IAM roles and policies

Amazon EKS cluster

EKS worker node group

AWS Region:

ap-south-1

EKS Cluster:

pathnex-eks-terraform

Terraform state is stored remotely in an Amazon S3 bucket.

5. GitHub Actions Authentication with AWS

Configured GitHub Actions to authenticate with AWS using OpenID Connect (OIDC).

IAM Role:

GitHubActionsTerraformEKSRole

This avoids storing long-lived AWS access keys in GitHub repository secrets.

6. Docker Image Build and Amazon ECR

Created a Dockerfile to containerize the Java Spring Boot application.

Docker image repository:

hello-eks

ECR registry:

372492155696.dkr.ecr.ap-south-1.amazonaws.com

The pipeline builds the image, authenticates with Amazon ECR, tags the image using the Git commit SHA, and pushes it to ECR.

7. Kubernetes Deployment on Amazon EKS

Created Kubernetes manifests to deploy the Java application.

Deployment configuration:

Deployment name: hello-eks

Replicas: 2

Container port: 8080

Image: Amazon ECR image

Readiness probe: /health

Service configuration:

Service name: hello-eks

Service type: NodePort

Service port: 80

Target port: 8080

NodePort: 32078

The readiness probe checks whether the application is ready to receive traffic.

8. Application Access using NodePort

The EKS worker nodes are hosted in private subnets. Therefore, their private IP addresses cannot be accessed directly from a laptop over the public internet.

The application is accessed using an EC2 jump server and an SSH tunnel.

Example:

ssh -i /path/to/key.pem \
  -L 32078:10.0.12.142:32078 \
  ec2-user@<JUMP_SERVER_PUBLIC_IP>

Keep the SSH session open and access:

http://localhost:32078

Alternatively, use Kubernetes port forwarding:

kubectl port-forward service/hello-eks 8080:80

Then access:

http://localhost:8080

CI/CD Pipeline Stages

The GitHub Actions workflow automates the following stages:

Unit Testing: Build the Java application and execute unit tests using Maven.

SonarQube Analysis: Analyze source code quality using SonarQube Cloud.

Terraform: Provision or manage AWS infrastructure.

Docker Build: Build the Java application container image.

Amazon ECR: Push the image to the ECR repository.

Kubernetes Deployment: Update the application deployment on Amazon EKS.

Verification: Check the deployment rollout and application availability.

Useful Commands

Check EKS Cluster

aws eks update-kubeconfig \
  --name pathnex-eks-terraform \
  --region ap-south-1

Check Worker Nodes

kubectl get nodes -o wide

Check Pods

kubectl get pods -o wide

Check Deployment

kubectl get deployment hello-eks

Check Service

kubectl get svc hello-eks

Check Deployment Rollout

kubectl rollout status deployment/hello-eks

Check Pod Logs

kubectl logs deployment/hello-eks

Check Pod Events

kubectl describe pods -l app=hello-eks

Troubleshooting Performed

Issue

Resolution

Maven could not find pom.xml

Added the Java application under the app/ directory.

Docker build could not find the JAR

Corrected .dockerignore so the generated JAR was available to Docker.

ECR repository creation failed

Updated the GitHub Actions IAM role permissions.

ECR immutable image tag conflict

Used a new Git commit SHA for the image tag.

EKS kubeconfig update failed

Configured the correct EKS cluster name in GitHub repository variables.

Kubernetes access was unauthorized

Created an EKS access entry and associated the required access policy.

Readiness probe returned HTTP 404

Changed the probe endpoint from /api/hello to /health.

NodePort browser access timed out

Used an EC2 jump server and SSH tunneling to access the private worker node.

Current Deployment Status

Java application deployed successfully.

Two Kubernetes replicas running.

Both pods are healthy and ready.

Docker image pushed successfully to Amazon ECR.

Kubernetes NodePort service configured.

Application accessible through the EC2 jump server SSH tunnel.

Future Improvements

Add Kubernetes liveness and startup probes.

Add Helm charts for application deployment.

Integrate ArgoCD for GitOps-based deployments.

Add Prometheus and Grafana monitoring.

Implement automated rollback strategies.

Add separate development, staging, and production environments.

Improve deployment security using least-privilege IAM permissions.

Author

Kajal Bairagi

GitHub: https://github.com/kajalbairagi

Repository: https://github.com/kajalbairagi/eks-terraform-cicd-actions
