### Infrastructure Automation at Scale

Provision AWS EC2 servers with **Terraform**, then configure them and deploy a dockerized application with
**Ansible** and **docker-compose**, finding the servers automatically through the **AWS dynamic inventory**.

> Status: work in progress. Built step by step, see the commit history.

## Goal

One command creates the servers, one command deploys the application on all of them:

```
terraform apply          ->  VPC, subnet, security group, N x EC2 (tagged)
ansible-playbook site.yml ->  finds the EC2 hosts by tag, installs Docker, deploys the app stack
```

## Planned architecture

- **Terraform**: network (VPC, public subnet, internet gateway), security group, SSH key pair, EC2 instances, remote state in S3.
- **Ansible**: `aws_ec2` dynamic inventory (hosts are discovered by AWS tags, no static IP lists), roles `common`, `docker`, `app`.
- **Application**: a URL shortener (Flask + PostgreSQL + Redis behind nginx), run with docker-compose.
- **CI**: GitHub Actions checks (terraform fmt/validate, ansible-lint, yamllint).

## Roadmap

- [x] Repository initialised
- [ ] Terraform: provider, variables, network, security, EC2, outputs, remote state
- [ ] Ansible: dynamic inventory, roles
- [ ] Application and docker-compose stack
- [ ] CI checks
- [ ] Documentation and release
