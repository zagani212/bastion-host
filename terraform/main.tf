module "network" {
  source                    = "./network"
  public_subnet_cidr_block  = var.public_subnet_cidr_block
  private_subnet_cidr_block = var.private_subnet_cidr_block
}

module "security" {
  source                   = "./security"
  vpc_id                   = module.network.vpc_id
  public_subnet_cidr_block = var.public_subnet_cidr_block
}

resource "aws_key_pair" "bastion_key_pair" {
  key_name   = "bastion_key_pair"
  public_key = file("../keys/bastion/key.pub")
}
resource "aws_key_pair" "server_key_pair" {
  key_name   = "server_key_pair"
  public_key = file("../keys/server/key.pub")
}

resource "aws_instance" "bastion" {
  ami             = var.ami
  subnet_id       = module.network.public_subnet_id
  instance_type   = var.instance_type
  key_name        = aws_key_pair.bastion_key_pair.id
  security_groups = [module.security.sg_id]

  tags = {
    Name = "Bastion"
  }
}

resource "aws_instance" "server" {
  ami             = var.ami
  subnet_id       = module.network.private_subnet_id
  instance_type   = var.instance_type
  key_name        = aws_key_pair.server_key_pair.id
  security_groups = [module.security.sg_id]

  tags = {
    Name = "Server"
  }
}