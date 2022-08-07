# Course Planner

### Lecture Update Checksheet

- **Update** First Slide remove (2010) and add Semeter 1, 2022
- **Update** Last Slide
- EVERYTHING must be uploaded to CANVAS as PDF only 
- To convert to PDF use **FILE > EXPORT** not PRINT
  - Powerpoint lectures: File > Export
  - Typora Tutorials: File > Export > Pdf



### Course Syllabus

**Course Schedule (COSC2759 / Semester 1, 2022)**

Click the link to go to the detailed [Part B (Links to an external site.)](http://www1.rmit.edu.au/courses/COSC27592210) or more general [Part A (Links to an external site.)](http://www1.rmit.edu.au/courses/053173) of the course guide.

Release Rules:

- By the end of week N release the lab N+1 and release lectures N+1 & N+2
- eg by the end of WK 0 release LEC 1, LEC 2
- eg by the end of WK 1 release LAB 2, LEC 2, LEC 3
- eg by the end of WK 2 release LAB 3, LEC 3, LEC 4



| Assignment Title                   |  %   | Available from | Due Date         | Due+5 (Late Submission Deadline) | Assignment Material |
| ---------------------------------- | :--: | -------------- | ---------------- | -------------------------------- | ------------------- |
| Assignment 01 (setup a CI process) | 35%  | 7  Mar 0:00    | Sun 10 Apr 23:59 | 15 Apr 23:59                     |                     |
| Assignment 02 (setup a CD process) | 45%  | 11  Apr 0:00   | Sun 22 May 23:59 | 27 May 23:59                     |                     |
| Assignment 3 (one-way video)       | 20%  | 23 May 8:00    | Sun 12 Jun 23:59 | 17 Jun 23:59                     |                     |



By the **end date** have Assignment, Lecture and Lab columns set to AVAIL

- UPD - Review / Update Needed. Make sure all CircleCI content is replaced with GitHub Actions
- AVAIL – Committed to git & uploaded to Canvas
- ** - Needs futher review, and to be uploaded again
- DONE – class has been run. Integrate feedback

| **Week**                                    | **Start to end**           | **Topics**                                                   | **Assignment**                  | **Lecture**                 | **Lab**     |
| :------------------------------------------ | :------------------------- | :----------------------------------------------------------- | :------------------------------ | :-------------------------- | :---------- |
| *0                                          | 21/02/2022 to 27/02/2022   | [Preparation for start of course. GitHub Classroom. GitHub Actions. Meet Tutors] |                                 | LEC1 DONE<br />LEC2 AVAIL |             |
| *1                                          | 28/02/2022 to 06/02/2022   | Course overview, introduction, what is  DevOps, principles, concepts, How DevOps Enables Agile | ASN1 UPD                    | LEC 3 AVAIL           | LAB 2 AVAIL |
| *2                                          | 07/03/2022 to 13/03/2022   | Git, Continuous Integration,  Artefacts: the concepts of git with a focus on Branching and why  branching is important. Continue Integration as a practice and build  artefacts, what are they and how are they used. | Assignment 1 release<br />7 MAR | LEC 4 AVAIL      | LAB 3 AVAIL |
| *3                                          | 14/03/2022 to 20/03/2022 | Automated Testing, what is Automated  Testing, how it works as part of CI and the various types of automated tests  that exist. This includes Unit Testing, Integration Testing, Code Coverage  Tests & Static Code Analysis.<br />https://source.servian.com/rmit-university/lectures |                                 | LEC 5 AVAIL | LAB 4 AVAIL |
| *4                                          | 21/03/2022 to 27/03/2022 | The fundamentals of AWS, this includes  S3, EC2, Load Balancing, Introduce 3 tired architecture, Security Groups,  AutoScaling Groups. This lecture should prob keep simple and cover off these  concepts using the console. |                                 | LEC 6 UPD | LAB 5 UPD |
| *5                                          | 28/03/2022 to 03/04/2022 | Infrastructure as Code: Terraform,  Configuration Management. This lecture is focused on understanding  Infrastructure as Code & Config Management. We will look at the  fundamentals of IaC & CM, why it is important. We will work with  Terraform and Ansible. |                                 | **LEC 7 UPD** | **LAB 6 UPD** |
| 6                                           | 04/04/2022 to 10/04/2022 | Continuous Delivery and Continuous  Deployment, Release Management, Automated compliance. Covers the fundamentals  of CD/CD, what are they and their differences. What is a CD & What is the  goal of CD? Also look at Compliance and some example standards, why standards  exist and how we enforce compliance in the cloud. What is release management  and its release management in DevOps? | Assignment 1 due (**35%**)      | **LEC 8 UPD** | **LAB 7 UPD** |
| 7                                           | 11/04/2022 to 24/04/2022<br />LEC-7 21 APRIL<br /><br />LAB-7 RUN 12/22 APRIL | Operations: Logging, Monitoring, Backup, Security:  Week 7 will look at how we operationalise services, effectively  observability, logging and monitoring. Why do we have logging and what are  the modern practices (Single pane of glass) how we implement it in the cloud  and how we can use cloud services (CloudWatch) to monitor the health of our  services. | *Assignment 2 release*          | **LEC 9 UPD** | **LAB 8 UPD** |
| **MID-SEMESTER BREAK (14-20  April, 2022)** |                            |                                                              |                                 |  |             |
| 8                                           | 25/04/2022                 | Containers, Kubernetes, HELM - Week 8  will introduce the concept of containers, how they differ from VMs, why they  are important, we will look at Docker in-depth and concepts such as  docker-compose. |                                 | **LEC 10 UPD** | **LAB 9 UPD** |
| 9                                           | 02/05/2022                 | Database Change Management: this week  will look at the concepts of Database change management, introduce concepts  of stateless & stateful and its importance in DevOps/IT, How to manage  zero downtime changes and the tools used to help in managing change. |                                 | **LEC 11 UPD** | **LAB 10 UPD** |
| 10                                          | 09/05/2022                 | Advanced Deployment Methodologies:  Blue/Green, Red/Black, Canary Deployments, What to use & When?: this week  will look at Advanced Deployment methodologies, so blue/green &  red/black, canary deployments how they differ and when you should use each  one. |                                 | **LEC 12 UPD** |             |
| 11                                          | 16/05/2022                 | Guest lecture                                                | Assignment 2 due (**45%**)      |                             |             |
| 12                                          | 23/05/2022                 | Revision, course recap & DevOps  related employability advice | *Assignment 3 release*          |                             |             |
| 13                                          | 30/05-05/06/2022           | **SWOT vac week**                                            |                                 |                             |             |
| 14-16                                       | 06/06-24/06/2022           | Assessment period                                            | Assignment 3 due (**20%**)      |                             |             |

##  

# Release Assignment Process

1. Upload Assignment to Files
2. Release Assignment
3. Announce it has been released. tell them don't panic, we will cover more topics in the lectures. I will be discussing the Assigment in the lecture this week
4. In Lec 2, spend 20 mins on assigment 1 and tell them consultation time

# Assignment Git Repos

1. Private Template https://github.com/ashley-mallia/cosc2759-assignment-1-solution has `solution branch` with solution and `main` branch without solution
2. Public Template https://github.com/ashley-mallia/cosc2759-assignment-1-student is created from 1 `main` branch
3. Github Classroom uses 2 to create student repos, but there is no connection between history.

# Assignment 1

https://github.com/nemo0/notes-tonight

https://www.studytonight.com/post/notepad-app-using-nodejs-mongodb-and-express



Rubric

- Really good marks if
  - they can get codecov-action uploading to the site  (a image of codecov website showing trend)
  - interpreting the total percentage stat returned from jest 
- 

### Assignment 1 Solution Tips

- See GitHub flow slide in Lecture 2 - CI both on feature branch and also on pull_request

- If your workflow triggers on the `pull_request` event, `GITHUB_SHA` will be set to the merge commit, and `actions/checkout` will check out the merge of the PR.

- https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows

- ```
  on:
    push:
    - master
    - release-*
    pull_request:
  ```

  

- REPORTS FROM TESTS MUST BE PUBLISHED TO GITHUB ACTIONS
  - Linting (eslint report)
  - Unit Test (jest report) https://github.com/marketplace/actions/jest-coverage-report
  - 


# Assignment 2

Host MongoDB in a container (because we don't have access to Document DB). Ask the students to explain why this is wrong for production.



**For Assignment 2 - Start with a blank repo that has an update.sh - that script will checkout the repo**

- Example Here https://github.com/ASU-CompMethodsPhysics-PHY494/PHY494-assignments-skeleton/blob/master/scripts/update.sh
- Update project to use DynamoDB https://github.com/dynamoose/dynamoose/issues/461
- NOTE: We just want to connect to a DynamoDB TABLE not a CLUSTER (we can't make a cluster)
- `Your dynamoose.AWS.config.update and dynamoose.local function calls should always be the first interaction you have with Dynamoose` 
- aws dynamodb list-tables --endpoint-url https://dynamodb.us-east-1.amazonaws.com
- open finder at a point `open ~/.aws`



## AWS Acadamy

https://awsacademy.instructure.com/

email + .awsacademy

## Lab 4

- run mongo db from image using container https://stackoverflow.com/questions/57549439/how-do-i-use-docker-with-github-actions
- Node JSScan



## Useful Git Tip To Reuse

- rerere

- merging script https://gist.github.com/bitmingw/414c1781412f4ece07087ab6f2ce42f8

  

```
git config --global alias.lol "log --graph --decorate --pretty=oneline --abbrev-commit"
git config --global alias.lola "log --graph --decorate --pretty=oneline --abbrev-commit --all"

[alias]
        lol = log --graph --decorate --pretty=oneline --abbrev-commit
        lola = log --graph --decorate --pretty=oneline --abbrev-commit --all
[color]
        branch = auto
        diff = auto
        interactive = auto
        status = auto
```





## Lab 5

1. Set `open ~/.aws/credentials`

2. aws sts get-identity

   ```
   {
       "UserId": "AROAQCADHCY5DQSW7ZPIL:user1879557=Ashley_Mallia",
       "Account": "004301723194",
       "Arn": "arn:aws:sts::004301723194:assumed-role/voclabs/user1879557=Ashley_Mallia"
   }
   ```

   

3. ```
   terraform version
   Terraform v1.1.7
   on darwin_amd64
   + provider registry.terraform.io/hashicorp/aws v4.8.0
   ```

4. ```
   aws --version
   aws-cli/2.1.1 Python/3.7.4 Darwin/20.6.0 exe/x86_64
   ```

5. `terraform init`

6. terraform plan 

7. terraform apply --auto-approve

8. terraform apply --destroy 



terraform graph | dot -Tsvg > graph.svg



We are using Terraform v1.1 or higher

We are using AWS Provider v3



# K8S

- Switch kubectl to AWS EKS `aws eks update-kubeconfig --region us-east-1 --name rmit-k8s`
- 











