# Yandex.Cloud Infrastructure with Terraform

This project uses Terraform to deploy a basic cloud infrastructure in Yandex.Cloud.

## Description

The Terraform configuration in this repository creates the following resources:
*   A **Virtual Private Cloud (VPC)** to provide an isolated network environment.
*   A **VPC Subnet** within the network with the CIDR block `192.168.10.0/24`.
*   A **Compute Instance (VM)** running Ubuntu 20.04 LTS.
*   The VM is assigned a public IP address for external access.
*   An SSH public key is installed on the VM to allow secure remote access.

## Prerequisites

*   A Yandex.Cloud account.
*   [Terraform](https://www.terraform.io/downloads.html) (v1.0.0+) installed.
*   [Yandex.Cloud CLI](https://cloud.yandex.com/en/docs/cli/quickstart) installed and configured.
*   An SSH key pair generated on your local machine.


## How to Use

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/YourUsername/your-repo-name.git
    cd your-repo-name
    ```

2.  **Prepare your variables:**
    *   Rename the example variables file: `mv terraform.tfvars.example terraform.tfvars`.
    *   Edit `terraform.tfvars` and fill in your actual Yandex.Cloud credentials and the path to your public SSH key.

3.  **Initialize Terraform:**
    This command downloads the necessary provider plugins.
    ```bash
    terraform init
    ```

4.  **Plan the deployment:**
    This command shows you what resources will be created.
    ```bash
    terraform plan
    ```

5.  **Apply the configuration:**
    This command builds the infrastructure.
    ```bash
    terraform apply
    ```

## Outputs

After a successful deployment, Terraform will output the public IP address of the virtual machine.

| Name                     | Value                                 |
| ------------------------ | ------------------------------------- |
| `external_ip_address_vm` | The public IP of the deployed VM. |

---
*This is an educational project for an assignment.*