# GitHub Runner Setup

This project defines a default configuration for a GitHub Runner. It creates a Ubuntu Docker container (with access to the host machine's daemon Docker) where the runner runs.

This way, the runner will have all the shell and Docker functions, and if you need more, simply add them to the Dockerfile.

Feel free to clone and use.

## Requirements

|      Tool      | Version |
| :------------: | :-----: |
|     Docker     | 28.0.4  |
| Docker Compose | 2.34.0  |

### .env for register

Create a .env file following .env_sample and add the GitHub token (you can get it on: Repo -> Settings -> Actions -> Runners -> New self-hosted runner).

### Scripts

It is necessary to allow the execution of scripts by running:

```bash
chmod +x ./*.sh
```

You may need to run the scripts as sudo if your user does not have the correct Docker permissions.

## Running

### Start

To create the volume and image, start the Docker container and set permissions on the Docker group and volume:

```bash
./start.sh
```

### Stop

To remove the container, image and volume:

```bash
./stop.sh
```

### Delete

To remove the container, image, volume, unregister the runner, and delete the config directory (which stores the runner information):

```bash
./delete.sh
```

### Register

DO NOT RUN this script. It is used only inside the docker to register and start the runner.

<h6 align="center">by David Propato <a href="https://GitHub.com/Propato">@Propato</a></h6>
