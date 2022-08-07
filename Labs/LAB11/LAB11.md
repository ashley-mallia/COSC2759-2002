# COSC2759 Tutorial/Lab Week 11

## Goals of this lab

In this tutorial we will practice our **Terraform** and **Ansible** using the files for Assignment 2.

## Tool Check

Run the following commands to make sure you have all the tools you need in your terminal.

We recommend on MacOS and Linux you use `bash` or `zsh` and on Windows you can run Linux/Ubuntu in a Virtual Machine or `WSL2` (`WSL2` is preferred).

You don't need to upgrade your tools, so long as what you have installed is close.

```
make --version
	GNU Make 3.81

terraform --version
	Terraform v1.1.9

ansible --version
	ansible [core 2.12.5]
	
aws --version
	aws-cli/2.7.0 Python/3.9.12 Darwin/21.4.0 source/x86_64 prompt/off
```

## Connect To AWS

1. Log into AWS Academy https://awsacademy.instructure.com/login/canvas

2. Follow the same procedure as in LAB6 to start an AWS instance and update your `~/.aws/credentials` file.

3. Test that your AWS access works running `aws sts get-caller-identity`. You should get a response like the following:

   ```json
   {
      "UserId": "AROAQCADHCY5DQSW7ZPIL:user1879557=John_Doe",
      "Account": "004301723194",
      "Arn": "arn:aws:sts::004301723194:assumed-role/voclabs/user1879557=John_Doe"
    }
   ```

   Remember: Your session will expire every 4 hours, after which you will need to again update your credentials file.

## Get the code

1. Clone this repo into your https://github.com/ashley-mallia/cosc2759-assignment-2-student by changing the origin as done in previous labs.

**Note:** The directory where you have cloned the repo is referred to as the **root** directory. Keep your terminal in the root directory, and use `make` commands from there.

## Terraform Part
### Run Bootstrap

1. First we create some resources to store our terraform state. You should not delete the resources created in this step, they need to remain intact once they are created. From the root directory run:

   ```shell
   make bootstrap
   ```

   You will get a result like:

   ```json
   Apply complete! Resources: 5 added, 0 changed, 0 destroyed.
   
   Outputs:
   
   aws_docdb_cluster_paramater_group_id = "tls-disable"
   dynamoDb_lock_table_name = "rmit-locktable-lcw8bs"     <<< use this value below
   state_bucket_name = "rmit-tfstate-lcw8bs"              <<< use this value below
   ```

2. We need to tell infra project to use these backend settings. Update `infra/main.tf` append the following code block, be sure to use the correct setting in the correct location:

   ```json
   terraform {
     backend "s3" {
       bucket            = "rmit-tfstate-#####"          <<< update from value above
       key               = "assignment-2/infra-deployment"
       region            = "us-east-1"
       dynamodb_endpoint = "https://dynamodb.us-east-1.amazonaws.com"
       dynamodb_table    = "rmit-locktable-#####"        <<< update from value above
     }
   }
   ```

3. Save and commit your change to `infra/main.tf`

### Initalise your Infra Repo

4. Initialise your terraform repo, run `make infra-init` in your root directory. You will get an error

    ```
    │ Error: Invalid expression
    │
    │ On vpc.tf line 2: 
    │ Expected the start of an expression, but found an invalid expression token.
    ```

### Setup VPC & Network

5. Follow the error message, go to `infra/vpc.tf`. Follow what you did in Lab 6 to create a VPC

   ```json
   resource "aws_vpc" "main" {
     cidr_block = "10.0.0.0/16"
   }
   ```

6. Initialise your terraform repo, run `make infra-init` in your root directory. Be sure it says:

    ```
    Successfully configured the backend "s3"! Terraform will automatically
    use this backend unless the backend configuration changes.
    ...
    Terraform has been successfully initialized!
    ```

7. Follow what you did in Lab 6 to create an Internet Gateway, Default Route Table, and 9 subnets.

    - To validate & format your terraform repo, run `make infra-validate`
    - To see what changes your terraform template will create, run `make infra-plan`
    - To show the plan, then apply, run the following `make infra-apply`

8. When your `infra/vpc.tf` is complete and fully applied, add the changes to git and commit it.

### Create an ec2 key-pair

9. When you first run `make infra-apply` you may get this error message:

   ```
   │ Error: Invalid function argument
   │
   │   on ec2.tf line 3, in resource "aws_key_pair" "deployer":
   │    3:   public_key = file("/tmp/keys/ec2-key.pub")
   │
   │ Invalid value for "path" parameter: no file exists at "/tmp/keys/ec2-key.pub";
   ```

10. To create a key-pair that will be used to ssh into your ec2 instances, run `make ssh-gen` from the root directory. You only need to run this **once**.

11. If you now run `make infra-apply` it will succeed.

    ```
    Apply complete! Resources: 13 added, 0 changed, 0 destroyed.
    ```

### Setup EC2

12. Setup 2 EC2 instances as per previous Lab
13. Make sure you output the ip addresses of the who EC2 instances as `web_public_ip` and `db_public_ip`

## Ansible Part
### run-ansible.sh

1. `run-ansible.sh` need to create a `inventory.yml`. Get the IP addresses for the `web` and `db` server using `terraform output` in the proper format.

2. Once `inventory.yml` is written, call the  `ansible-playbook` command to execute your `playbook.yml`

3. You should pass variables into the playbook for your database url also

4. Below is an example you can use to create a working `run-ansible.sh`

    ```bash
    # Example run-ansible.sh
    
    #!/bin/bash
    set +ex
    
    echo "web:" > inventory.yml
    echo "  hosts:" >> inventory.yml
    echo "    $(cd ../../infra && ?????):" >> inventory.yml
    echo "db:" >> inventory.yml
    echo "  hosts:" >> inventory.yml
    echo "    $(cd ../../infra && ?????):" >> inventory.yml
    
    ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -v -i inventory.yml \
    -u ec2-user --private-key ~/keys/ec2-key ../playbook.yml -e \
    "db_url=$(cd ../../infra && terraform output ?????)"
    ```

### service.tpl

4. Update `service.tpl` so that it has the correct `Environment=` variables and `ExecStart=` command.
5. This file will be run by playbook.yml on the `web` server so that the application will be started any time the server starts.

### playbook.yml

1. Your playbook will contain 2 "plays", one will run on the web host, the other on the db host.

2. You will probably want to add the following to your playbook to make sure you are running as root.

   ```
   become: yes
   ```

3. On the `web` host you need to 

   - install node js, which you can do like this:

       ```yaml
           - name: Obtain Repo Setup Script for Node
             get_url:
               url: https://rpm.nodesource.com/setup_15.x
               dest: /tmp/node-setup.sh
               mode: 0777
       
           - name: Execute the script
             become: yes
             command: sh /tmp/node-setup.sh
       
           - name: Updgrade all packages
             become: yes
             yum:
               name: "*"
               state: latest
       
           - name: Install NodeJs
             become: yes
             yum:
               name: "nodejs"
               state: latest
       ```

   - Update the pack statement in your makefile to look like this, then run `make pack` to create a package for your application.

       ```makefile
       pack:
       	cd src && npm pack
       	mkdir -p ansible/files
       	mv src/notes-1.0.0.tgz ansible/files
       ```

   - In `playbook.yml`, you will need to install this package onto the web server.

   - you will also need to use an ansible `template` and `service` to write `service.tpl ` and ensure it is started.

4. On the `db host` you need to install and run mongodb:4.0 



### Quick Setup and Teardown

To instantiate your infra in AWS, execute the following command from the root directory:

```
make infra-up
```

To destroy the infra already deployed in AWS, ensure your AWS Programmatic credentials are set and execute the following command from the root directory:

```
make infra-down
```



*Well done! You are well on your way to completing the assignment 2 !*
