#  COSC2759 Lab/Tutorial Week 2

Practiacal classes run twice weekly, attend one:

- Tuesday 5:30 pm - 7:30 pm with Thomas Pfundt (lecturer will also attend)
- Friday 1:30 pm - 3:30 pm with Prakash Adhikari



## Introduction (15 mins)

- Tutors introduce themselves
- Go around the room and have each student introduce themselves, say
  something interesting about themselves, what they hope to learn from
  this course



## Discussion (30 mins)

-   What is DevOps?

-   Why do you want to learn about DevOps?

-   What are some of the tools that you would use in DevOps?

-   How do we benefit from it?

-   Why does Agile and DevOps work so well together?

-   How has the cloud helped popularize DevOps?

-   What are some examples where the principle “Everything as code”
    doesn’t apply?

-   What are some of the things you would measure in DevOps?



## Configuring Tools (45 mins)

Go through with the students how to set up the tools we will be using in
the course and how to configure them.

***PRO TIP:** You are going to install several software tools. The installation instructions depend on your operting system. You will use these tools for the rest of the course, so take time to understand what you are installing and how the tools work together.

### Students on Windows Machines

We recommend you install a virtual machine (e.g. VirtualBox) and run Ubuntu 20.04.4. You will then install and do all work for this course within that virtual machine. By doing this you are making yourself an Ubuntu user and you will follow installation steps for Ubuntu

#### Recommended: Install Virtualbox and Ubuntu

1. Download Virtualbox https://download.virtualbox.org/virtualbox/6.1.32/VirtualBox-6.1.32-149290-Win.exe
2. Download Virtualbox Extension Pack https://download.virtualbox.org/virtualbox/6.1.32/Oracle_VM_VirtualBox_Extension_Pack-6.1.32.vbox-extpack
3. Download Ubuntu 20.04.4 LTS Image:
   https://mirror.internet.asn.au/pub/ubuntu/releases/20.04.4/ubuntu-20.04.4-desktop-amd64.iso
4. Install Virtualbox
5. Install Virtualbox Extension Pack (see https://www.virtualbox.org/manual/ch01.html#intro-installing)
6. Start a Virtual Machine using the Ubuntu Image. 

*You can hybernate your virtual machine and restart it to continue. It is just like having another computer, inside your regular machine.*

#### Alternative: Use WSL2

For Windows 10 and above, you can enable **WSL2** (Windows Subsystem for Linux Version 2) which allows native linux commands to run within windows. Using WSL2 does not require you to install Virtualbox or Ubuntu. It can be easier, but some of the error messages can be hard to work out.

If you decide to use WSL2, please note the teaching team does not guarantee to provide support for this option. It wil be your responsibility to use google to work out how to fix problems you may come across during installation.

*Fixing problems is a day-to-day activitly for a DevOps Engineer and so this should be seen as part of the learning experience.*



### Install Homebrew

For macOS or Linux, you can use homebrew https://brew.sh which is an installation manager. Often a single homebrew command will fully install a piece of software instead of having to run several individual steps. If you don't want install homebrew, just lookup how to install the tool without it.
*It is your computer and your environment, so long as the software is installed and works, the installation method your choice.*



### Setup Github & SSH Authentication 

#### Install Git Command Line Client

1. If you have not done so already, register on website: https://www.github.com
2. Install git by following the step for you OS https://github.com/git-guides/install-git 

#### Install Git Visual Client

Graphical Git clients and command line tool affect your repo in exactly same way. You can change git clients any time without affecting your repository.

3. On Windows, I  recommend TortoiseGit https://tortoisegit.org/download/
4. On MacOS/Linux (Ubuntu) you can install SourceTree https://www.sourcetreeapp.com/

#### Setup SSH Authentication

1. Set up SSH key for access to git from the local command line.

**PRO TIP**: *Don't use HTTPS to access git. Uses SSH, it's the industry standard and teaches you about SSH.*

```bash
# generate a public/private key pair
$ ssh-keygen -t ed25519 -C "myname@devops"
> press enter at every prompt with no input
...
Your identification has been saved in /Users/johndoe/.ssh/id_ed25519
Your public key has been saved in /Users/johndoe/.ssh/id_ed25519.pub
```

3. Follow these step https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account to paste the public key into your github account

4. Follow the steps https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection to test that you can authenticate to github

```
$ ssh -T git@github.com
Hi john-doe! You've successfully authenticated, but GitHub does not provide shell access.
```

#### Special Files

There are two files that a git repository reads for settings, you commit these files like any other file.

`.gitignore` - specifies the files or paths that git should not track (for example temporary files, bin directory, local credential files). To permenantly prevent untracked files from appearing in `git status`, add them to `.gitignore`

`.gitattributes` - specifies rules about how git should treat files and handle lineendings. You should always add one of these files to your repo to ensure your line endings are consistently handled.

```bash
# add a default .gitattributes file to your repo
echo "*      text=auto" > .gitattributes
git add .gitattributes
```



#### Create a repo

5. Create a repository in GitHub
6. Clone that repo to your local machine
7. Make a change to the repo
8. Run `git add, git commit and git push`, to see your changes appear in your github repo
9. Make a change to the repo directly in the browser
10. run `git pull`to bring the change into your local files



### Install Terraform

Go to https://learn.hashicorp.com/tutorials/terraform/install-cli 

#### On Mac

Follow the instructions under the `Homebrew on OS X` tab

#### On Linux (Ubuntu)

Follow the instructions under the `Linux` tab, then `Ubuntu/Debian` tab



### Install Visual Studio Code

Highly recommended, but any other IDE will work fine

#### On Mac
Install with `$ brew install --cask visual-studio-code`

#### Windows/Linux
Install from https://code.visualstudio.com/



### Install AWS CLI v2

#### Any OS

1. Install with `$ brew install awscli`

2. Once installed run `aws --version` to ensure the awscli is installed and that it is version 2

```bash
$ aws --version
aws-cli/2.1.1 Python/3.7.4 Darwin/20.6.0 exe/x86_64
```



### Install Docker

#### On Mac

Install Docker Desktop from https://docs.docker.com/desktop/mac/install/

#### On Windows

**(We recommend using Ubuntu VM instead)**
Install Docker Desktop from https://docs.docker.com/desktop/windows/install/

#### On Linux (Ubuntu)

Run step 1 instructions from https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-on-ubuntu-20-04



### Install Docker Compose 

#### On Mac

Nothing to do. `docker compose` is already part of `docker`

#### On Linux (Ubuntu)

Run step 1 instructions from https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-compose-on-ubuntu-20-04





*Congatulations on completing Lab 2. We will learn all about how to use these tools in future sessions. If you spend some time reading online, it will help give you more understanding of what these tools do.*
