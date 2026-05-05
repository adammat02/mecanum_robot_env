# mecanum_robot_env

Docker environment for the mecanum robot based on ROS2 Jazzy.

## What's included

Cloned and built at image build time:
- [mecanum_robot](https://github.com/adammat02/mecanum_robot.git)
- [sllidar_ros2](https://github.com/Slamtec/sllidar_ros2.git)
- [ros_battery_monitoring](https://github.com/ipa320/ros_battery_monitoring.git)
- [rviz_2d_overlay_plugins](https://github.com/teamspatzenhirn/rviz_2d_overlay_plugins.git)

## Usage

```bash
# Build the image
docker compose build

# Start the container
docker compose up -d

# Open a shell
docker compose exec mecanum_robot bash

# Rebuild with fresh code from all repos
docker compose build --no-cache
```

## Notes

- `network_mode: host` — ROS2 DDS discovery works across the network (`ROS_DOMAIN_ID=0`)
- Requires `/dev/ttyUSB0` (LiDAR) and `/dev/ttyACM0` (microcontroller) on the host
