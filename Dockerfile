FROM osrf/ros:jazzy-desktop-full

# Install dependencies, FastDDS, and Starship requirements
RUN apt-get update && apt-get install -y \
    ros-jazzy-rmw-fastrtps-cpp \
    ros-jazzy-desktop \
    python3-colcon-common-extensions \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Starship binary
RUN curl -sS https://starship.rs/install.sh | sh -s -- -y

# Create workspace
ENV WORKSPACE=/home/ros_ws
WORKDIR $WORKSPACE/src

# Ensure the config directory exists for the volume mount
RUN mkdir -p /root/.config

# Setup .bashrc: Source ROS FIRST, then Starship
RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc && \
    echo 'eval "$(starship init bash)"' >> /root/.bashrc

WORKDIR $WORKSPACE