# EDC Digital Clearing House - Helm Chart

## Overview

This Helm chart deploys the **Digital Clearing House Service** as part of the Eclipse Dataspace Connector (EDC) ecosystem. The Digital Clearing House is a Node.js REST API service that provides endpoints for processing and managing clearing house entries with data user, data holder, timestamp, and action information.

## Features

- **RESTful API** - Express.js-based service with Swagger documentation
- **Health Monitoring** - Built-in health check endpoints
- **Session Management** - Express session middleware for state management  
- **CORS Support** - Cross-origin resource sharing configuration
- **TypeScript** - Type-safe development with full TypeScript support
- **Kubernetes Native** - Designed for cloud-native deployments

## Prerequisites

- Kubernetes cluster (k3d version v5.x.x )
- Helm 3.x
- kubectl configured to access your cluster

## Installation

### Quick Start


1. **Install the chart**:
   ```bash
   make  uninstall && make clean && make build && make install 
   ```


### Configuration

The chart can be customized using the `values.yaml` file. Key configuration options include:

- **Service Configuration**: Port, type, and networking settings
- **Resource Limits**: CPU and memory allocation
- **Environment Variables**: Application-specific configuration
- **Ingress Settings**: External access configuration

Example custom values:
```yaml
service:
  type: ClusterIP
  port: 3001

resources:
  limits:
    cpu: 500m
    memory: 512Mi
  requests:
    cpu: 250m
    memory: 256Mi
```

## Usage

Once deployed, the Digital Clearing House service provides:

- **API Documentation**: Available at `<service-url>/api-docs/`
- **Health Check**: Available at `<service-url>/health`
- **Clearing House Endpoints**: RESTful API for data exchange operations


## Chart Structure

```
helm-edc-digital-clearing-house/
├── Chart.yaml              # Chart metadata
├── values.yaml             # Default configuration values
├── charts/                 # Chart dependencies
├── components/             # Component-specific configurations
│   └── DCH/               # Digital Clearing House component
├── helm/                  # Helm templates
└── README.md              # This file
```
## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make your changes and test thoroughly
4. Commit your changes: `git commit -am 'Add new feature'`
5. Push to the branch: `git push origin feature/your-feature`
6. Create a Pull Request

### Development Guidelines

- Follow Helm chart best practices
- Test changes with different Kubernetes versions
- Update documentation for configuration changes
- Ensure backward compatibility when possible

## Versioning

This chart follows [Semantic Versioning](https://semver.org/):
- **MAJOR**: Incompatible API changes
- **MINOR**: Backward-compatible functionality additions  
- **PATCH**: Backward-compatible bug fixes

Current version: **1.0.0**

## License

This project is licensed under the terms specified in the main EDC project.

## Support

- **Documentation**: See the main EDC documentation
- **Issues**: Report issues in the project repository
- **Community**: Join the EDC community discussions

For more information about the EDC ecosystem, visit the [Eclipse Dataspace Connector](https://github.com/eclipse-edc/Connector) project.