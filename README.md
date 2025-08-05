

# KIND Cluster Setup

To create a local Kubernetes cluster with 1 control-plane and 1 worker node using KIND, run:

```sh
kind create cluster --config kind-cluster.yaml
```

To delete the cluster, run:

```sh
kind delete cluster
```

# Simple REST API Helm Chart

This repository includes a sample Helm chart to deploy a simple REST API using the public `kennethreitz/httpbin` image.

## Usage

1. Install the chart:
   ```sh
   helm install my-rest-api ./helm-chart
   ```
2. Check the deployment:
   ```sh
   kubectl get pods,svc
   ```

You can customize the image and resources in `helm-chart/values.yaml`.
