# Updating Your Assignment Repository

`17 MARCH 2022`



- If you have made **NO COMMITS** to your repository, follow  `Method A` to create a new repo with latest code.
- If you **HAVE MADE COMMITS** to your repository, then use either `Method B1` or `Method B2`
  - `Method B1` will not keep git history of your commits.
  - `Method B2` does keep history, but uses more advanced git commands. 

- These methods are suggestions. If you are already comfortable with git, you can use whatevery method you like.



## Method A: Download assignment, starting anew

*These steps are like those in LAB 3. Clone the updated repository. Replace the origin with your own repo and Push.*

1. Get the git url for *your* assignment repository, it will look like `git@github.com:rmit-computing-technologies/cosc2759-assignment-1-YOUYOU.git`. You will use this in step 4.

2. `clone` the updated assignment repo to your local machine: https://github.com/ashley-mallia/cosc2759-lab-3

3. ```bash
   git clone git@github.com:ashley-mallia/cosc2759-assignment-1-student.git cosc2759-assignment-1
   cd cosc2759-assignment-1
   ```

4. Change the remote and push this local branch to your newly created GitHub repository

   ```bash
   git remote rm origin
   git remote add origin `git@github.com:rmit-computing-technologies/cosc2759-assignment-1-YOUYOU.git` 
   git push -u origin main -f
   
   	To https://github.com/rmit-computing-technologies/cosc2759-assignment-1-YOUYOU
   	+ 1234abc...972dd7c main -> main (forced update)
   ```

5. Run the following line and that will confirm you have the latest version of the assignment code, it says `972dd7c`.

   ```bash
   git branch -avv
     * main                972dd7c [origin/main] Updated 17 MAR 2022
       remotes/origin/main 972dd7c Updated 17 MAR 2022
   ```

**You have an updated repository**

6. Create a new `feature branch` from `main`

   ```bash
   git checkout -b feature/cool-branch-name
   ```



## Method B1: Update repository, copy over existing files

1. Make sure you have your current repository checked out and all your work it committed. Rename this directory `mywork` so that it is easy to refer to.

2. **Do all the steps in `Method A` to create a new directory called `cosc2759-assignment-1` with the latest code.**

3. You will now have two directories (repositories) on your computer:

   - The `mywork` directory is a repo with your commits in it.
   - The `cosc2759-assignment-1` repo has the lastest changes you need.

4. You now need to to **manually** copy the files **you have changed** from the `mywork` repo to the `cosc2759-assignment-1` repo.

   - Look though the commits you made in the `mywork` repository to see what files you have changed and make sure you copy them over.
   - Use a comparison tool like Beyond Compare to compare the directories `mywork` against `cosc2759-assignment-1`. You will see several files have changed. You only need to copy over the files **you have edited** from the `mywork` repo to the `cosc2759-assignment-1` repo.

5. Once you have copied your files to the `cosc2759-assignment-1` repo, `add`, `commit` and `push` your files.

   ```bash
   # after you have copied the files over 
   git status
   git add .
   git commit -m "commit my files"
   git push
   ```

6. **Continue your work in the `cosc2759-assignment-1` directory - this is now the repository you should work from**

7. Since you have copied all the files you needed, you can delete the `mywork` directory.



## Method B2: Update repository, use git rebase to keep commits

- There are many ways git can update a repository and preserve your commits. If you are realy stuck email me at ashley.mallia@rmit.edu.au and i'll help you through it. 

- I suggest you print these instructions and tick each command as you run it. **Do not skip any steps.**

  


1. In your repository run the following steps and make sure `git status` says
   `Your branch is up to date with 'origin/main'. nothing to commit, working tree clean`

   ```bash
   git checkout main
   git pull
   git status
     On branch main
     Your branch is up to date with 'origin/main'.
     nothing to commit, working tree clean
   ```

2. Run the following command once. After which you will always be able run `git lol` to show a graph of commits.

   ```bash
   # you only need to run this command once on your machine, it is saved globally
   git config --global alias.lol "log --graph --decorate --pretty=oneline --abbrev-commit"
   ```

3. show a log of the commits on `main`. Make sure the first line says `HEAD -> main, origin/main, origin/HEAD`. Your graph will have different hashes and comments, but this is an example.

   ```bash
   git lol
     *   6abae4f (HEAD -> main, origin/main, origin/HEAD) Merge pull request #3
     |\
     | * e275733 (origin/feature/assignment1) Adding an src to node js
     * | 9a7f595 Merge pull request #2
     |\|
     | * 7dbf1f1 Added working directory
     * | 40f3dd0 Merge pull request #1
     |\|
     | * e165fc1 Updated ci-pipeline YML 1.0
     |/
     * beac614 Filled in name , filled in student ID
     * e809fc3 Initial commit
   ```

4. push a backup of the current `main` branch and call it `old-main`

   ```bash
   git push origin main:old-main
   	* [new branch]      main -> old-main
   ```

5. rename `main` to `my-work`

   ```bash
   git branch -m my-work
   ```

6. fetch the **new code** onto a new branch called  `main`. 

   ```bash
   git fetch git@github.com:ashley-mallia/cosc2759-assignment-1-student.git main:main
   	* [new branch]      main       -> main
   	
   git checkout main
   	Switched to branch 'main'
   	
   git log --oneline
   	* 972dd7c (HEAD -> main) Updated 17 MAR 2022
   ```

7. You are now going to tell git to move all **your** commits (which excludes the initial commit) from `my-work` to be on top of the new `main` branch. In git language: you are rebasing your branch onto `main`.

   ```bash
   git rebase --onto main $(git rev-list --max-parents=0 my-work) my-work
   	Successfully rebased and updated refs/heads/my-work
   ```

8. **That's it! git has moved your commits.** You can see below it starts at `972dd7c` and all the commits have been replayed on top of it. The merges have been excluded because they don't have content. 

   ```bash
   git lol
     * e26eff2 (HEAD -> my-work) Adding an src to node js
     * 881c229 Added working directory
     * 97fc418 Updated ci-pipeline YML 1.0
     * ed570e2 Filled in name , filled in student ID
     * 972dd7c (main) Updated 17 MAR 2022
   ```

9. Now just rename `my-work` to be `main`

   ```bash
   git branch -M main
   ```

10. Push this `main` to to the server

    ```
    git push -u origin main -f
    ```

11. The branch `origin/old-main` exists on the server as reference, but you can delete it once you are comfortable your files are all there.

12. Create a new `feature branch` from `main`, and keep going. **Important Point:** The branch you were working on before this process needs to be created again. Use the commands below, with option `-B` to ensure that the branch is forced to the new location. The name `feature/assignment` is only an example, you can name your feature branch whatever you like.

    ```bash
    git checkout main
    git checkout -B feature/assignment1  `<< use -B to force branch creation`
    git push -f
    ```

    

   