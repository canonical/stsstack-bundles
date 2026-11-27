# Sunbeam

[Sunbeam](https://canonical.com/openstack/docs) (Canonical OpenStack) is a Kubernetes-based OpenStack distribution managed via the `openstack` snap.

This module provisions Ubuntu 24.04 (`noble`) node(s) in your Juju model and provides a `configure` script to install the `openstack` snap and bootstrap a standard Sunbeam deployment.

## Getting Started

Change directory into `sunbeam` and generate and deploy the bundle with defaults:

```console
cd sunbeam
./generate-bundle.sh --name sunbeam --run
```

By default, this deploys a single Ubuntu 24.04 (`noble`) unit with constraints `cores=4 mem=16G root-disk=100G` (the minimum recommended resources for a single-node Sunbeam deployment).

To see all available options, run:

```console
./generate-bundle.sh --help
```

You can check the status of your deployment with:

```console
watch -c juju status --color
```

## Bootstrapping and Configuring Sunbeam

Once all units are *active/idle*, run `./configure` to install the `openstack` snap, prepare the node(s), bootstrap the Sunbeam cluster, and configure the cloud with defaults:

```console
./configure
```

The `configure` script supports the following options (see `./configure --help`):

- `--channel <channel>`: Snap channel for `openstack` (default: `2024.1/stable`)
- `--role <roles>`: Sunbeam node role(s) (default: `control,compute,storage`)
- `--manifest <file>`: Path to a Sunbeam manifest YAML file
- `--openrc <file>`: Output path for the generated demo `openrc` file (default: `demo-openrc`)
- `--skip-configure`: Skip running `sunbeam configure` after bootstrapping

Once `./configure` finishes, you can source the generated `demo-openrc` file or SSH into the primary node to interact with Sunbeam:

```console
juju ssh sunbeam/0
sunbeam dashboard-url
```
