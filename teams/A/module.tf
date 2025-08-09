module "ec2" {
  source = "../../modules/ec2"
  instance = "t2.micro"
  ami      = "ami-12345678" # Replace with a valid AMI ID
  region   = "ap-south-1"
}


resource "aws_eip" "this" {
    domain = "vpc"
    instance = module.ec2.instance_id
}