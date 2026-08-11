# woeusb-ng-docker

[woeusb-ng](https://github.com/WoeUSB/WoeUSB-ng) unofficial docker image

#### Usage

- Pull image
````bash
docker pull arfshl/woeusb-ng
````

- Run woeusb-ng GUI

````bash
xhost +local:docker && docker run -it --rm --privileged \
-e DISPLAY=$DISPLAY \
-v /tmp/.X11-unix:/tmp/.X11-unix \
-v /dev:/dev \
-v /run/udev:/run/udev \
-v /home/$USER:/home/$USER \
arfshl/woeusb-ng woeusbgui
````

- Run woeusb-ng CLI

````bash
# enter container shell session
docker run -it --rm --privileged \
-v /tmp/.X11-unix:/tmp/.X11-unix \
-v /dev:/dev \
-v /run/udev:/run/udev \
-v /home/$USER:/home/$USER \
arfshl/woeusb-ng /bin/bash

# then run woeusb
woeusb
````
