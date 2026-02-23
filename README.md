# tf-mod-networking

Shared Terraform networking module for Azure virtual network and subnet provisioning.

This module does **not** require real Azure credentials. It uses `locals` to simulate
networking resource outputs, making it safe for `terraform validate` without provider auth.

---

## Usage

Reference this module from a sibling repo using a local git source path:

```hcl
module "networking" {
  source = "git::../tf-mod-networking?ref=v1.0.0"

  environment   = "dev"
  address_space = "10.0.0.0/16"
  subnet_count  = 3
}
```

To upgrade to v2:

```hcl
module "networking" {
  source = "git::../tf-mod-networking?ref=v2.0.0"

  environment   = "dev"
  address_space = "10.0.0.0/16"
  subnet_count  = 3
}
```

> **⚠ Breaking Change in v2.0.0:** The output `subnet_ids` has been renamed to
> `private_subnet_ids`. Update all references accordingly.

---

## Versions

| Version | Tag      | Outputs                          |
|---------|----------|----------------------------------|
| v1      | v1.0.0   | `vnet_id`, `subnet_ids`          |
| v2      | v2.0.0   | `vnet_id`, `private_subnet_ids`  |

See [CHANGELOG.md](CHANGELOG.md) for full details.

---

## Variables

| Name            | Type   | Default        | Description                          |
|-----------------|--------|----------------|--------------------------------------|
| `environment`   | string | `"dev"`        | Environment name (dev, staging, prod)|
| `address_space` | string | `"10.0.0.0/16"`| Address space for the virtual network|
| `subnet_count`  | number | `3`            | Number of subnets to create          |

---

## Contract

A machine-readable contract is available at
[`contract/networking.contract.json`](contract/networking.contract.json).
Consumers can use this to validate module identity and expected outputs per version.

---

## Development

### Format

```bash
make fmt
```

### Validate

```bash
make validate
```

### Validate a specific version tag

```bash
git checkout v1.0.0
make validate

git checkout v2.0.0
make validate
```

---

## Repository Structure

```
tf-mod-networking/
├── main.tf                          # Root module (current version)
├── variables.tf
├── outputs.tf
├── versions/
│   ├── v1/                          # Archived v1 source
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── v2/                          # Archived v2 source
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── contract/
│   └── networking.contract.json     # Machine-readable module contract
├── CHANGELOG.md
├── Makefile
└── README.md
```

---

## Git Tagging Strategy

The repo root always contains the "active" module code for the current version.
Git tags point to the commit where the root module matches that version.

### How the tags were created

```bash
# 1. Initialize repo and commit v1 as the root module
git init
git add .
git commit -m "feat: v1.0.0 — initial networking module with subnet_ids output"
git tag -a v1.0.0 -m "v1.0.0: initial release"

# 2. Replace root module files with v2 code, commit, and tag
cp versions/v2/main.tf main.tf
cp versions/v2/variables.tf variables.tf
cp versions/v2/outputs.tf outputs.tf
git add .
git commit -m "feat!: v2.0.0 — BREAKING CHANGE: rename subnet_ids to private_subnet_ids"
git tag -a v2.0.0 -m "v2.0.0: rename subnet_ids to private_subnet_ids (BREAKING)"
```

### Checking out a specific version

```bash
git checkout v1.0.0   # Root module exposes subnet_ids
git checkout v2.0.0   # Root module exposes private_subnet_ids
```
