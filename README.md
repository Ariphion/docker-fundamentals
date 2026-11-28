# Docker Fundamentals — Containers, Images, and Persistent Data



## Part 1: Running and Exploring Containers



### Step 1: Run the Hello World Container

I ran the `hello-world` container from Docker Hub to verify that Docker is installed and running properly on my machine.

```bash

docker run hello-world

```

![Hello World Terminal Output](screenshots/DockerRunHWCMD.png)

![Hello World in Docker Desktop](screenshots/HWInDocker.png)



### Step 2: Run an Interactive Ubuntu Container

I launched a new Ubuntu container in interactive terminal mode (`-it`) to access its bash shell. The -i flag keeps input open, and -t gives a terminal inside the container

```bash

docker run -it ubuntu

```

![Run Ubuntu Container](screenshots/RunIUContainer.png)



### Step 3: Install `curl` and Test Internet Access

Inside the running Ubuntu container, I updated the package list, installed `curl`, and checked internet connectivity by requesting headers from Google.

```bash

apt-get update && apt-get install -y curl

curl -I https://www.google.com

```

![Curl Internet Test](screenshots/curlTest.png)



### Step 4: Exit the Container

I exited the interactive Ubuntu container shell and returned to my Windows Command Prompt.

```bash

exit

```

![Exit Container](screenshots/exit.png)



### Step 5: List and Remove Containers

I listed all containers on my system (including stopped ones) and removed a stopped container using its ID.

```bash

docker ps -a

docker rm 6496dfb5b320

docker ps -a

```

![List and Remove Containers](screenshots/rmCont.png)



---



## Part 2: Building a Custom Python Application Image



### Step 1: Create a Working Directory for the Project

I created a new local directory named `docker-app` and navigated into it.

```cmd

mkdir docker-app

cd docker-app

```

![Project Directory Setup](screenshots/DockerAppDirSetup.png)



### Step 2: Create a Simple Python Script

Inside the project directory, I created `app.py` containing a simple print statement.

```python

print("Hello from my custom Docker Python container!")

```



### Step 3: Create a `Dockerfile`

I created a `Dockerfile` (and renamed it to remove the `.txt` extension) using `python:3.11-slim` as the base image to copy and execute `app.py`.

```dockerfile

FROM python:3.11-slim

WORKDIR /app

COPY app.py .

CMD ["python", "app.py"]

```

![Dockerfile Setup](screenshots/DockerAppDirSetup.png)



### Step 4: Build the Docker Image

I built the custom Docker image from my `Dockerfile` and named it `hello-python-app`.

```cmd

docker build -t hello-python-app .

```

![Build Python Image](screenshots/pythonBuilt.png)



### Step 5: Run a Container from the Created Image

I ran a container from the newly built `hello-python-app` image and verified its console output in both CMD and Docker Desktop.

```cmd

docker run hello-python-app

```

![Run Python Container](screenshots/runPythonContainer.png)

![Python Container in Docker Desktop](screenshots/pythonContainerInDockerApp.png)



### Step 6: Tag the Image and List All Images

I tagged `hello-python-app` with version `v1.0` and listed all local Docker images to verify both tags appear.

```cmd

docker tag hello-python-app hello-python-app:v1.0

docker images

```

![Tag and List Images](screenshots/imagesAndList.png)



---



## Part 3: Using Docker Volumes for Persistent Data



### Step 1: Create a Named Docker Volume

I created a persistent named Docker volume called `super-data-volume`.

```cmd

docker volume create super-data-volume

```

![Create Volume and First Container](screenshots/volumeContainer1.png)



### Step 2: Run a Container with the Volume Mounted

I started an interactive Ubuntu container (`container-one`) with `super-data-volume` mounted to the `/data` directory inside the container.

```cmd

docker run -it --name container-one -v super-data-volume:/data ubuntu

```

![Mount Volume to First Container](screenshots/volumeContainer1.png)



### Step 3: Create and Save a File Inside the Container

Inside the mounted `/data` folder, I created `test.txt`, verified its contents, and exited the first container.

```bash

echo "Hello! This time machine resists container changes." > /data/test.txt

cat /data/test.txt

exit

```


### Step 4: Run a Second Container with the Same Volume and Verify Persistence

I started a separate container (`container-two`) mounted to the same `super-data-volume` and confirmed that `test.txt` and its contents were preserved.

```cmd

docker run -it --name container-two -v super-data-volume:/data ubuntu

ls /data

cat /data/test.txt

```

![Verify Data in Second Container](screenshots/volumeContainer2.png)