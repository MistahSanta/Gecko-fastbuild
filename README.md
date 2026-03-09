## What is the repo

This repo aims to simplify the build process and setup process for Gecko by using a devcontainer, allowing building Gecko on all operating systems  

## Requirement

- vscode
- Docker

## Notes 

- This repo uses submodule. Ensure you clone Gecko as well by running:
`git clone --recurse-submodules <repo_name>` for first clone. If you already
clone without submodules, grab it by `git submodule update --init --recursive`
- To build this devcontainer will take a while. Get your popcorn. 
- For windows, WSL 2 is needed to install Docker 

## How to build using .devcontainer (platform independent)

First, install Docker desktop and select your Operating System and follow that guide to install Docker Desktop: 

[Install Docker desktop guide](https://docs.docker.com/desktop/setup/install/linux/)


Open the repo inside the Docker Dev container by (on vscode) presss CTRL -> SHIFT -> P to open the menu and click on `Dev Container: Rebuild and Reopen in Container`. This will bulid the environment for you - it's going to take a while.

## Run Gecko Demo

To run Gecko inside the devcontainer. Open up two terminal. In the first terminal, run the demo:

```bash
~/ardupilot_recovery/prepare_checkpoint.sh
```

In the second terminal, connect to the tmux 

```bash
tmux attach -t geck_recovery_block
```