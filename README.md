# Yandex.Cloud Multi-Environment Infrastructure with Terraform

This project uses Terraform to deploy and manage two separate environments, **Staging** and **Production**, in Yandex.Cloud. The infrastructure is defined as code, following best practices for state management and environment separation.

## Project Architecture

This project demonstrates two key professional Terraform concepts:

1.  **Remote State Management:** The Terraform state is not stored locally. It is securely managed in a **Yandex Object Storage (S3) bucket**, which acts as a remote backend. This is essential for team collaboration and state locking.

2.  **Multi-Environment Deployment:** **Terraform Workspaces** are used to create and manage distinct environments (`staging` and `production`) from a single, unified codebase. The code is written dynamically to:
    *   Create uniquely named resources (e.g., `vm-staging`, `vm-production`).
    *   Deploy different resource configurations for each environment (e.g., a larger VM for production, a smaller one for staging).

### Resources Created per Environment

For each environment (`staging` and `production`), Terraform will create:
*   A **Virtual Private Cloud (VPC)** (e.g., `net-staging`).
*   A **VPC Subnet** inside the network.
*   A **Compute Instance (VM)** running Ubuntu 22.04 LTS with a public IP address.
*   An SSH public key is installed on the VM for secure remote access.

## Prerequisites

*   A Yandex.Cloud account.
*   [Terraform](https://www.terraform.io/downloads.html) (v1.0.0+) installed.
*   [Yandex.Cloud CLI](https://cloud.yandex.com/en/docs/cli/quickstart) installed and configured.
*   An SSH key pair generated on your local machine.
*   A Yandex Object Storage (S3) bucket created to serve as the remote backend.
*   AWS CLI credentials (`~/.aws/credentials`) configured with Yandex.Cloud static access keys.

## How to Use

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/YourUsername/your-repo-name.git
    cd your-repo-name
    ```

2.  **Configure the Backend:**
    *   Edit the `backend.tf` file and replace the placeholder `bucket` name with the name of your S3 bucket.

3.  **Prepare your variables:**
    *   Rename the example variables file: `mv terraform.tfvars.example terraform.tfvars`.
    *   Edit `terraform.tfvars` and fill in your actual Yandex.Cloud credentials and the path to your public SSH key.

4.  **Initialize Terraform:**
    This command will initialize the project and configure the remote S3 backend.
    ```bash
    terraform init
    ```

5.  **Deploy an Environment:**
    To deploy, you must first select the desired workspace and then run `apply`.

    **To deploy the Staging environment:**
    ```bash
    terraform workspace select staging
    terraform apply
    ```

    **To deploy the Production environment:**
    ```bash
    terraform workspace select production
    terraform apply
    ```

## Outputs

After a successful deployment, Terraform will output the public IP address of the virtual machine for the selected environment.

| Name                     | Value                                        |
| ------------------------ | -------------------------------------------- |
| `external_ip_address_vm` | The public IP of the deployed VM.            |


## Proof of Deployment

*(This is where you will paste the Markdown links for your screenshots)*

**1. Remote Backend and Workspaces in Yandex Object Storage**
*Screenshot showing the `env:` folder with `staging` and `production` state files.*

**2. Deployed Virtual Machines (Staging & Production)**
*Screenshot from the Yandex.Cloud console showing `vm-staging` and `vm-production` running.*

**3. Deployed VPC Networks (Staging & Production)**
*Screenshot from the Yandex.Cloud console showing `net-staging` and `net-production`.*

---
*This is an educational project for an assignment demonstrating multi-environment IaC management.*