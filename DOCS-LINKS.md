# Official Documentation Links

## Terraform core and AWS provider
- Terraform AWS Provider overview: https://developer.hashicorp.com/terraform/tutorials/aws-get-started/aws-build
- Provider configuration: https://developer.hashicorp.com/terraform/language/providers/configuration
- Resource syntax: https://developer.hashicorp.com/terraform/language/resources/syntax
- Outputs: https://developer.hashicorp.com/terraform/language/values/outputs

## Terraform AWS resources used in this template
- aws_vpc: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc
- aws_subnet: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/subnet
- aws_internet_gateway: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/internet_gateway
- aws_eip: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eip
- aws_nat_gateway: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/nat_gateway
- aws_route_table: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table
- aws_route_table_association: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table_association
- aws_security_group: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
- aws_lb: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb
- aws_lb_target_group: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_target_group
- aws_lb_listener: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_listener
- aws_launch_template: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/launch_template
- aws_autoscaling_group: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_group
- aws_dynamodb_table: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dynamodb_table
- aws_lambda_function: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function
- aws_lambda_permission: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_permission
- aws_api_gateway_rest_api: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_rest_api
- aws_api_gateway_resource: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_resource
- aws_api_gateway_method: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_method
- aws_api_gateway_integration: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_integration
- aws_api_gateway_deployment: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_deployment
- aws_api_gateway_stage: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/api_gateway_stage
- aws_efs_file_system: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_file_system
- aws_efs_mount_target: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/efs_mount_target

## AWS service docs relevant to this project
- API Gateway overview: https://docs.aws.amazon.com/apigateway/latest/developerguide/welcome.html
- Lambda proxy integration: https://docs.aws.amazon.com/apigateway/latest/developerguide/set-up-lambda-proxy-integrations.html
- Lambda functions: https://docs.aws.amazon.com/lambda/latest/dg/welcome.html
- DynamoDB core components: https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.CoreComponents.html
- EFS user guide: https://docs.aws.amazon.com/efs/latest/ug/whatisefs.html
- Application Load Balancer guide: https://docs.aws.amazon.com/elasticloadbalancing/latest/application/introduction.html
- Target groups for ALB: https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-target-groups.html
- Auto Scaling groups for EC2: https://docs.aws.amazon.com/autoscaling/ec2/userguide/auto-scaling-groups.html
- Launch templates: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-launch-templates.html
- VPC user guide: https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html
- Security groups: https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html
- NAT gateways: https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html
- Amazon Linux 2023: https://docs.aws.amazon.com/linux/al2023/ug/what-is-amazon-linux.html
