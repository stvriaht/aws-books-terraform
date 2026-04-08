Upload semua file ke folder yang sama di CloudShell, lalu jalankan:

terraform init
terraform validate
terraform plan
terraform apply

Output penting:
- alb_dns_name
- books_api_url
- books_api_id_url
- efs_id

Yang versi ini:
- pakai Node.js + Express sesuai repo
- frontend static dari public/index.html
- API_URL ditulis otomatis ke .env
- EFS_LOG_PATH ditulis otomatis ke .env
- mount EFS ke /mnt/efs
- log request ditulis ke /mnt/efs/logs/app.log
- app jalan di port 5000 lewat pm2

Contoh test:
curl $(terraform output -raw books_api_url)
curl -X POST $(terraform output -raw books_api_url) -H "Content-Type: application/json" -d '{"title":"Buku AWS"}'
open http://$(terraform output -raw alb_dns_name)
