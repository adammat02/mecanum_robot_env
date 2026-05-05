FROM ros:jazzy-ros-base

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git \
    python3-colcon-common-extensions \
    python3-rosdep \
    libserial-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /ros2_ws/src

RUN git clone https://github.com/adammat02/mecanum_robot.git \
    && git clone https://github.com/Slamtec/sllidar_ros2.git \
    && git clone https://github.com/ipa320/ros_battery_monitoring.git \
    && git clone https://github.com/teamspatzenhirn/rviz_2d_overlay_plugins.git

WORKDIR /ros2_ws

RUN rosdep update --rosdistro jazzy \
    && apt-get update \
    && rosdep install --from-paths src --ignore-src -r -y \
    && rm -rf /var/lib/apt/lists/*

SHELL ["/bin/bash", "-c"]

RUN source /opt/ros/jazzy/setup.bash \
    && colcon build --symlink-install

RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc \
    && echo "source /ros2_ws/install/setup.bash" >> /root/.bashrc

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
