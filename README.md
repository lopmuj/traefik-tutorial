# Traefik Tutorial

This project provides a boilerplate for setting up Traefik as a reverse proxy and load balancer in
front of your applications.
It includes a basic configuration for Traefik, along with example services to demonstrate how to
route traffic to different applications based on hostnames and paths.

For TLS termination, the boilerplate is configured to use Let's Encrypt to automatically obtain and
renew SSL certificates for your domains.
This ensures that your applications are served securely over HTTPS without the need for manual
certificate management.

Moreover, it also includes a settings to enable Traefik's dashboard, which allows you to monitor and
manage your Traefik instance through a web interface.

## SmallStep

This boilerplate also includes a configuration for SmallStep, which is a tool for managing and
issuing TLS certificates (self-host Let's encrypt).
It can be used as an alternative to Let's Encrypt for environments where you want more control over
your certificate authority or need to issue certificates for internal services.

## Architecture

In the docker-compose file, we have defined the following services:

- `traefik`: The Traefik reverse proxy and load balancer.
- `maintenance`: A simple service that serves a maintenance page, which can be used to display a
  message when your main application is down for maintenance.
- `cats`: A sample application that serves a page of cats images, demonstrating how to route traffic
  to a specific service based on the hostname or path.
- `smallstep`: A service for managing TLS certificates using SmallStep, which can be used to issue
  and manage certificates for your applications.

## Usage

To use this boilerplate, follow these steps:

1. Clone the repository to your local machine.
2. Navigate to the project directory.
3. Update everywhere you see the `#######` with your own domain name.
4. Run `docker-compose up` to start the services.
