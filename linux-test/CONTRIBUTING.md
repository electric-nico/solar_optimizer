# Linux container environment

This directory contains the Linux-only container setup. It leaves the shared
`.devcontainer/`, root `requirements_*.txt`, and root scripts unchanged. A
single Linux image is layered on the image built from the existing
`.devcontainer/Dockerfile`. It installs Python dependencies directly from the
root `requirements_dev.txt` and `requirements_test.txt`. Home Assistant and
pytest run in separate containers created from this same image.

Install Podman (recommended on Rocky Linux) or Docker. From the repository
root, start the standalone Home Assistant development container with:

```bash
bash linux-test/run_dev_container.sh
```

In another terminal, run all tests in a separate, temporary container:

```bash
bash linux-test/run_tests.sh
```

To run a subset, pass pytest arguments, for example:

```bash
bash linux-test/run_tests.sh tests/test_battery.py
```

Podman is used by default. To use Docker, prefix either command with
`CONTAINER_ENGINE=docker`. The Home Assistant port defaults to `9123` and can
be changed with `LINUX_DEV_PORT`.

The root requirements remain at the versions on `main`. The Linux-specific
startup wrapper creates Python's user-site directory before starting Home
Assistant, without changing the shared startup script.
