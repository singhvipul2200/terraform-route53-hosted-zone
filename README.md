# Terraform AWS Route53 Hosted Zone Deployment

This project provisions a **Public Route 53 Hosted Zone** in AWS using Terraform.

Hosted Zone:  
`kubevpro.jktravelgo.biz`

AWS Region:  
`us-east-1`

---

# Prerequisites

Before deploying the infrastructure, complete the following setup.

---

# 1. Create an IAM User in AWS

Login to AWS Console:  
https://aws.amazon.com/console/

## Steps

1. Go to:
   `IAM → Users → Create User`

2. Enter username:
   Example:
   `terraform-user`

3. Enable:
   - Programmatic Access

4. Attach permissions:
   - For learning/testing:
     `AdministratorAccess`

   OR

   - Recommended production permissions:
     - AmazonRoute53FullAccess

5. Create user

6. Download or copy:
   - Access Key ID
   - Secret Access Key

Keep these credentials safe.

---

# 2. Install AWS CLI

Download AWS CLI:

https://aws.amazon.com/cli/

After installation, open **Git Bash** and verify:

```bash
aws --version
```

Example output:

```bash
aws-cli/2.x.x
```

---

# 3. Configure AWS CLI

Run:

```bash
aws configure
```

Enter:

```bash
AWS Access Key ID [None]: YOUR_ACCESS_KEY
AWS Secret Access Key [None]: YOUR_SECRET_KEY
Default region name [None]: us-east-1
Default output format [None]: json
```

Verify configuration:

```bash
aws sts get-caller-identity
```

---

# 4. Install Terraform

Download Terraform:

https://developer.hashicorp.com/terraform/downloads

Verify installation:

```bash
terraform -version
```

---

# 5. Create Terraform Files

Create the following files inside your project folder:

```bash
provider.tf
main.tf
variables.tf
outputs.tf
terraform.tfvars
```

Project structure:

```bash
route53-terraform/
│
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
└── terraform.tfvars
```

---

# 6. Initialize Terraform

Run:

```bash
terraform init
```

This downloads the AWS provider plugins.

---

# 7. Validate Terraform Code

```bash
terraform validate
```

---

# 8. Preview Infrastructure Changes

```bash
terraform plan
```

---

# 9. Deploy Infrastructure

```bash
terraform apply -auto-approve
```

Terraform will create:

- Route53 Hosted Zone
- Name Server Records

---

# 10. Verify Resources in AWS

Go to:

`AWS Console → Route53 → Hosted Zones`

You will see:

```bash
kubevpro.jktravelgo.biz
```

You can also verify using AWS CLI:

```bash
aws route53 list-hosted-zones
```

---

# 11. Terraform Outputs

After successful deployment:

```bash
hosted_zone_id = "ZXXXXXXXXXXXXX"

name_servers = [
  "ns-123.awsdns-12.com",
  "ns-456.awsdns-34.net",
  "ns-789.awsdns-56.org",
  "ns-101.awsdns-78.co.uk"
]
```

---

# 12. Destroy Infrastructure

To delete all created resources:

```bash
terraform destroy -auto-approve
```

This will remove:

- Route53 Hosted Zone
- Associated DNS configuration

---

# Useful Terraform Commands

## Format Terraform Files

```bash
terraform fmt
```

## Show Current State

```bash
terraform show
```

## List Resources

```bash
terraform state list
```

---

# Best Practices

- Never upload `.terraform/` folder to GitHub
- Never commit AWS credentials
- Use `.gitignore`
- Use least privilege IAM permissions in production
- Store Terraform state securely for production environments

---

# Example `.gitignore`

```gitignore
.terraform/
terraform.tfstate
terraform.tfstate.backup
*.tfvars
```

---

# Author

Terraform AWS Route53 Infrastructure Project

Built using:
- Terraform
- AWS Route53
