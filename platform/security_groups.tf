# En EKS no creamos security groups para EC2 web/backend manuales.
# El cluster y los node groups ya tienen security groups administrados por el módulo EKS.
# Este archivo queda reservado para reglas adicionales, por ejemplo RDS, Redis o servicios externos.
# Este archivo queda reservado para SG adicionales (RDS, Redis, etc.). Si NO usas RDS / Redis / servicios externos
# se puede eliminar este archivo.

resource "aws_security_group" "app_internal" {
  name        = "${local.project}-${local.env}-app-internal-sg"
  description = "Optional internal security group for platform services"
  vpc_id      = data.terraform_remote_state.infrastructure.outputs.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.project}-${local.env}-app-internal-sg"
  })
}