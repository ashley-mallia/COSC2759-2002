# COSC2759 Lab/Tutorial Week 3
`15 Mar 2022`

## Goals of this lab

-   Use git,  copy a repository, create feature braches and interact with GitHub
-   Create a GiHub Actions pipeline
-   Create an artefact within the pipeline and store the artefact

## Clone the lab repo

1. Go to GitHub and create a **private** repository called `cosc2759-lab-3`. Take note of the ssh url of your new repo, it will look something like: `git@github.com:john-doe/cosc2759-lab-3.git`. 

2. `Clone` this project down to your local machine: https://github.com/ashley-mallia/cosc2759-lab-3

3. The repository you are working on is called the `local repository`. A `remote repository` is any git server hosted somewhere else. Examine the `remotes` of your local repository to see the server it will connect to when running `fetch` and `push`. In most cases you will only have one `remote` called `origin`, but you can add, remove and change them.

   ```bash
   cd cosc2759-lab-3
   git remote -v
   	origin	git@github.com:ashley-mallia/cosc2759-lab-3.git (fetch)
   	origin	git@github.com:ashley-mallia/cosc2759-lab-3.git (push)
   ```

3. Change the remote and push this local branch to your newly created GitHub repository

   ```bash
   git remote rm origin
   git remote add origin git@github.com:john-doe/cosc2759-lab-3.git `<< REFER TO YOUR REPO`
   git branch -M main
   git push -u origin main
   ```
   
5. At this point your repo is an exact binary copy of the repo you cloned (including all history). How can you be confirm that your repository is absolutely identical to the source repository?

6. What we just did is `copy a repository`, with history. Another way to achieve something similar is to `fork a repository`. Yet another way is to downdown a zip of the repo and `create a new repository from the files`. What are the advantages and disadvantages of `copy` vs `fork` vs `create from files`?

## Create a feature branch

We will be using GitHub Flow branching stragety, so we should not commit directly to the `main` branch. Instead we should only merge into `main` by raising a pull request. 

1. Create a new feature branch `git checkout -b feature/lab3`
2. Run`git branch -avv` to list all your branches. See how the branch `feature/lab3` has no upstream set.
3. Push the new branch to the remote ```git push -u origin feature/lab3```
4. Run`git branch -avv` again, and you will see that `feature/lab3` now has an upstream set to `origin/feature/lab3`. In general, what is the difference between a branch called `abc` and `origin/abc`?
5. Go to GitHub and you will see your new branch listed there.

## Setup a GitHub Actions Pipeline

1. Create a new workflow configuration file. In the directory `.github/workflows` create a file named `lab3.yml` with the following content:

   ```yaml
   name: Lab3 Create Artefact
   
   on:
     push:
       branches:
         - main
     pull_request:
       branches:
         - main
   
   jobs:
     test:
       runs-on: ubuntu-latest
       steps:
         - uses: actions/checkout@v3
   
         - name: Use Node.js 16.x
           uses: actions/setup-node@v3
           with:
             node-version: "16"
             cache: "npm"
   ```

2. `push` (meaning `add`, `commit` and `push`) the above file to GitHub. If you click on the Actions tab, do you see it run?

3. In github, create a `pull request` to merge `feature/lab3` into `main`. Once merged, you should see your GitHub Action execute. Lesson: only the workflow files in the `commit` are exectued by GitHub.

4. We need to install node packages. Add the following step to the end of the file.

   ````yaml
   - run: npm clean-install
   ````

5. `push` the above file to GitHub. If you click on the Actions tab, do you see it run?
6. Update the file so that it will run the pipeline on every commit of a feature branch.
7. `push`, then in github, create a `pull request` to merge `feature/lab3` into `main`. You should see the pipeline run successfully on the `main` branch.
8. Go into the Actions tab, click on the build and expand the sections to see what happened at each step of the pipeline.

## Build and Save Artefacts

1. Review how to build a npm package to package up the
    application. The `npm pack` command produces a tar file that you can
    upload to an artifact store.

  The file is placed in the root directory and the name of the file will
  resemble `<pkg.name>-<pkg.version>.tgz`. The package variables are listed in the `package.json` file. Check the name and version to determine what the name of the tar will be.

2. Add a step to the job to package up the application and create the tgz file, use `npm pack`.

3. Add a step to the job to store the artefact in GitHub artefact store, use `actions/upload-artifact@v3`. Specify the `name` and `path` arguments.

4. `push` your changes to GitHub and run your pipeline. Do you see the generated artefact?

<img src="img/lab3-artefact.png" alt="lab3-artefact" style="zoom:80%;" />

5. We want the artifact file to have a different name every time it is generated, change the artifact `name` so that it appends `github.sha` to the end of the name of the artifact.

6. Limit the artefacts to be packaged and uploaded to the artefact store, only when triggered from the main branch. Hint: steps can be controlled with `- if: github.ref == 'refs/heads/main'`

   

## Looking Ahead

If you have time and are looking to challenge yourself, see if you can do the following. No instructions will be given for these steps.

1. On your local machine, review how to run tests for this node project. You are looking for commands related to `lint`, `unit-tests` and `integration-tests`.
2. Create a new feature branch and add steps to your job to run `lint` and `unit-tests` on this project (before creating the artefact).
3. Once the tests run and succeed, create a pull request and merge your changes into `main`.



###### Tutors Note
- Solution for this lab is https://github.com/ashley-mallia/cosc2759-lab-3-solution in `solution` branch.
- Lab sheets are in https://github.com/ashley-mallia/cosc2759-course-materials/tree/main/2022/Tutorials-Labs
