# Lecture 1
Course Overview

- Docker & Containerization is vital for Devops

- Each lecture builds on the last one, so if you miss one, please watch the lecture recordings. Even rewatch them to make sure you understand what was said



WEEK 1

**The Devops LifeCycle**

Plan - plan what to build. functional / non-functional requirements are

Code - devs write the codes

Build - commit to vcs, CI 

Test - CI

Release - package

Deploy - into an environemtent (production)

Operate - run it live

Monitor - monior HD space, CPU usage, network usage, how the users use the application. Companies an modify their product based on what is used / not used. 

As you go around you are <u>delivering</u>  the most important features

**The Traditional Model**

DevOps is cultural practice that improving the flow of information and collaboration between teams.

- Automate Everything (enables Devops => Automation) 
- You Built It, Your Run It (dev team owns bugs in prod, promote accountability)
- Everything as Code (humans make mistakes, using IaC is more accurate). Enables you to des
- Measure Everything (use information from monitoring to improve future development interactions, and improve the processes and workflows)

**The DORA Merics (DevOps Research and Assessment team)**

1. Change Lead Time - The time it takes to get committed code to run in production
2. Deployment Frequency - How often a software team pushes changes to production
3. Change Failure Rate - The share of incidents, rollbacks, and failures of all deployments
4. Time to Recovery - The time it takes to restore service in production after an incident



# Lecture 3

https://en.wikipedia.org/wiki/Software_testing#Testing_levels



**Integration testing** is conducted to evaluate the [compliance](https://en.wikipedia.org/wiki/Regulatory_compliance) of a system or component with specified [functional requirements](https://en.wikipedia.org/wiki/Functional_requirement).

 Integration testing takes as its input [modules](https://en.wikipedia.org/wiki/Module_(programming)) that have been unit tested, groups them in larger aggregates, applies tests defined in an integration [test plan](https://en.wikipedia.org/wiki/Test_plan) to those aggregates, and delivers as its output the integrated system ready for [system testing](https://en.wikipedia.org/wiki/System_testing).



**System testing** seeks to detect defects both within the "inter-assemblages" and also within the system as a whole. 

System testing is performed on the entire system in the context of either [functional requirement](https://en.wikipedia.org/wiki/Functional_requirements) specifications (FRS) or [system requirement](https://en.wikipedia.org/wiki/Requirements_analysis) specification (SRS), or both. System testing tests not only the design, but also the behaviour and even the believed expectations of the customer. It is also intended to test up to and beyond the bounds defined in the software or hardware requirements specification(s).[

## Lecture 4 - AWS

- While the clouds are different, they specialize in different areas, but they provide services for the same type of problem scopes.

- Azure is popular.

- Choice of cloud, is less about the technical, people, culture and skill choice.  If if you have a business that is heavily aligned to the Microsoft stack and suite, with Windows Servers and AD, it is easy for them to say Azure makes the most sense. So choice of cloud is a business choice. 

- How hard is it to get skilled people? There is massive skill shortage of people that use Google Cloud, therefore finding people will be harder, and so more expensive.

  

- Please make sure you shut down and destroy what you build.



### Demos

- Create VPC
  - lec-4-vpc
  - 10.0.0.0/16 
- Create IGW
  - lec-4-igw
- Create Route
  - Outbound Traffic - Add Rule 0.0.0.0/0 IGW
- Create a Subnet
  - public-az1
- You can split a /20 range into 4 /22 = 1024 IPs
   [CIDR Calculator](https://www.davidc.net/sites/default/subnets/subnets.html)

## Create EC2

- Create a EC2

  - AMIs

  - Go through the tabs

```bash
#!/bin/bash
yum update -y
amazon-linux-extras install -y lamp-mariadb10.2-php7.2 php7.2
yum install -y httpd mariadb-server
systemctl start httpd
systemctl enable httpd
usermod -a -G apache ec2-user
chown -R ec2-user:apache /var/www
chmod 2775 /var/www
find /var/www -type d -exec chmod 2775 {} \;
find /var/www -type f -exec chmod 0664 {} \;
echo "<?php phpinfo(); ?>" > /var/www/html/phpinfo.php
```

  - http://54.226.132.20/phpinfo.php

**BREAK**

## Load Balancer

- Entry point to application
- Destribute traffic across machines, or across availability zones
- Target Group
- ALB Layer 7 (HTTP)
- NLB Layer 4 - transport layer tcp/udp
- You dont want to round traffic to a dead instance

## Database

Make a Database



## Launch Config

ami-03190fe20ef6b1419



