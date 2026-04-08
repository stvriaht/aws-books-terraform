# Automation with Terraform - Template Repo

Template ini dibuat dari repo final yang kamu upload, lalu dirapikan supaya lebih enak dipakai ulang untuk praktik, ujian, atau demo.

## Arsitektur yang dibuat
- VPC dengan 2 public subnet dan 2 private subnet
- Internet Gateway, NAT Gateway, public route table, private route table
- Security group untuk ALB, EC2, dan EFS
- DynamoDB table `books`
- 4 Lambda function untuk CRUD: `bookcreate`, `bookget`, `bookput`, `bookdelete`
- API Gateway REST API stage `production`
- Application Load Balancer + target group port 5000 + listener HTTP 80
- Launch Template Amazon Linux 2023
- Auto Scaling Group 2 instance pada private subnet
- EFS untuk log aplikasi frontend Node.js
- Frontend Node.js + Express yang dipasang otomatis via `userdata.sh`

## Struktur file
- `provider.tf` : provider AWS dan versi Terraform/provider
- `variables.tf` : variabel utama template
- `vpc.tf` : VPC, subnet, IGW, NAT, route table
- `security_group.tf` : security group ALB dan EC2
- `efs.tf` : file system EFS dan mount target
- `dynamodb.tf` : tabel DynamoDB `books`
- `lambda.tf` : Lambda functions
- `apigateway.tf` : REST API, resource, method, integration, deployment, stage
- `alb.tf` : ALB, target group, listener
- `asg.tf` : AMI lookup, launch template, Auto Scaling Group
- `userdata.sh` : instal Node.js app frontend dan mount EFS
- `bookcreate.py`, `bookget.py`, `bookput.py`, `bookdelete.py` : source Lambda
- `*.zip` : package Lambda yang siap dipakai Terraform
- `outputs.tf` : output penting setelah apply
- `terraform.tfvars.example` : contoh input variabel
- `DOCS-LINKS.md` : kumpulan link dokumentasi resmi

## Cara pakai
1. Copy `terraform.tfvars.example` menjadi `terraform.tfvars`
2. Isi `lab_role_arn` sesuai akun/lab kamu
3. Jalankan:
   - `terraform init`
   - `terraform plan`
   - `terraform apply`
4. Ambil output:
   - `alb_dns_name`
   - `books_api_url`
   - `books_api_id_url`

## Validasi
### Browser
- Buka `http://<alb_dns_name>`
- Halaman frontend harus tampil dan tabel books bisa dimuat

### API test
- `GET  <books_api_url>`
- `POST <books_api_url>` body JSON `{ "title": "Harry Potter Series" }`
- `GET  <books_api_id_url>` ganti `{id}` dengan id hasil create
- `PUT  <books_api_id_url>` body JSON `{ "title": "Updated Title" }`
- `DELETE <books_api_id_url>` ganti `{id}`

## Catatan penting
- Template ini tetap mengikuti pola repo final asli.
- Nilai IAM role Lambda dijadikan variabel supaya tidak terkunci ke satu account.
- Instance type juga dijadikan variabel supaya lebih fleksibel.
