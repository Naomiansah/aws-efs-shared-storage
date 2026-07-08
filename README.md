#  Designing Shared Storage for a Multi-Server Web Application on AWS using Terraform

##  Project Overview

Modern web applications often run on multiple application servers to improve scalability and high availability. While this architecture distributes user requests efficiently, it also introduces a common challenge: **how do all application servers access the same uploaded files?**

This project demonstrates how Amazon Elastic File System (EFS) solves that challenge by providing a shared, scalable file system that multiple Amazon EC2 instances can mount simultaneously.

Using Terraform, I automated the deployment of the complete AWS infrastructure, including networking, compute resources, shared storage, and security configurations. The EC2 instances automatically mount the EFS file system during launch using EC2 User Data, eliminating the need for manual server configuration.

This project demonstrates Infrastructure as Code (IaC), AWS networking, Linux automation, and storage architecture best practices.



# Business Scenario

Imagine an online marketplace or property listing application where users continuously upload product images, property photos, invoices, profile pictures, and other shared content.

To support increasing traffic, the application runs on multiple Amazon EC2 instances behind a load balancer.

A user uploads:

```text
3-bedroom-house.jpg
```

The upload is processed by **EC2 Instance 1**.

Moments later, another customer views the same listing, but their request is routed to **EC2 Instance 2**.

If the uploaded image only exists on EC2 Instance 1, the second server cannot locate the file, resulting in broken images and an inconsistent user experience.

The architecture below solves this problem by allowing every application server to mount the same Amazon EFS file system, ensuring uploaded files are immediately available regardless of which server processes the request.



#  Solution Architecture

![Architecture](diagrams/architecture.png)



# Architecture Overview

The solution provisions:

- A custom Amazon VPC
- Two public subnets across separate Availability Zones
- An Internet Gateway
- Route tables and subnet associations
- Two Amazon EC2 instances running Amazon Linux 2023
- An encrypted Amazon Elastic File System (EFS)
- Two EFS Mount Targets
- Security Groups implementing least-privilege access
- Automatic EFS mounting using EC2 User Data



## Why Amazon EFS?

Amazon EFS was selected because the application needs multiple EC2 instances to access the same files at the same time.

EFS provides a **shared POSIX-compliant Linux file system**, which simply means it behaves like a normal Linux hard drive. Applications can create, read, update, and delete files using the same standard Linux file operations they already understand, without requiring code changes or manual file synchronization.

Because all EC2 instances mount the same shared file system, files uploaded through one server become immediately available to every other server connected to Amazon EFS.


#  Why Terraform?

Rather than provisioning infrastructure manually through the AWS Management Console, Terraform enables the environment to be deployed consistently using Infrastructure as Code.

Benefits include:

- Repeatable deployments
- Version-controlled infrastructure
- Reduced configuration drift
- Easier collaboration
- Faster environment provisioning



# Security Considerations

Security was designed following the **principle of least privilege**.

- SSH access is permitted only for administration.
- Amazon EFS accepts NFS traffic (Port 2049) only from the EC2 Security Group.
- EFS is encrypted at rest.
- Resources are tagged for easier management and cost tracking.

Instead of allowing traffic from IP ranges, the architecture references Security Groups directly, making it easier to scale while maintaining secure access.



#  Key Design Decisions

Several architectural decisions were made to improve scalability and maintainability.

- Deploy infrastructure using Terraform.
- Separate networking from compute and storage resources.
- Distribute EC2 instances across multiple Availability Zones.
- Automate server configuration with EC2 User Data.
- Use Amazon EFS as centralized shared storage.
- Implement Security Group referencing instead of broad CIDR access.



#  Trade-offs

Although Amazon EFS is an excellent choice for shared Linux file systems, it is not always the best storage option.

For applications that primarily serve static images, videos, or downloadable content directly to end users, Amazon S3 combined with Amazon CloudFront is generally a more scalable and cost-effective solution.

Amazon EFS was chosen for this project because the application requires multiple EC2 instances to access the same Linux file system simultaneously.



#  AWS Services Used

- Amazon VPC
- Amazon EC2
- Amazon Elastic File System (EFS)
- Amazon EFS Mount Targets
- Internet Gateway
- Route Tables
- Public Subnets
- Security Groups



#  Project Structure

```text
aws-efs-shared-storage/
│
├── README.md
├── .gitignore
│
├── diagrams/
│   └── architecture.png
│
├── screenshots/
│
└── terraform/
    ├── provider.tf
    ├── variables.tf
    ├── vpc.tf
    ├── security.tf
    ├── efs.tf
    ├── ec2.tf
    ├── userdata.sh
    ├── outputs.tf
    └── terraform.tfvars.example
```

---

#  Deployment

Initialize Terraform

```bash
terraform init
```

Validate the configuration

```bash
terraform validate
```

Review the execution plan

```bash
terraform plan
```

Deploy the infrastructure

```bash
terraform apply
```

Destroy the infrastructure

```bash
terraform destroy
```


#  Key Takeaways

Through this project, I gained hands-on experience in:

- Designing shared storage architectures on AWS
- Automating infrastructure using Terraform
- Configuring Linux servers with EC2 User Data
- Implementing secure networking using Security Groups
- Building highly available storage architectures across multiple Availability Zones
- Applying Infrastructure as Code best practices


#  Future Improvements

Given more time, I would enhance this architecture by:

- Deploying EC2 instances in private subnets
- Introducing an Application Load Balancer
- Using an Auto Scaling Group instead of fixed EC2 instances
- Refactoring the Terraform configuration into reusable modules
- Integrating AWS Systems Manager Session Manager for secure administration
- Implementing CI/CD using GitHub Actions



#  About Me

I'm **Naomi Ansah**, an aspiring Cloud Solutions Architect passionate about designing secure, scalable, and cost-effective cloud solutions using AWS and Infrastructure as Code.

This project is part of my cloud engineering portfolio as I continue building practical AWS solutions and strengthening my architecture and automation skills.