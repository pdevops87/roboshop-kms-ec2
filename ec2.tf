resource "aws_instance" "instance" {
  for_each = var.components
  depends_on = [aws_vpc.vpc,aws_security_group.sg]
  ami           = var.ami
  instance_type = each.value["instance_type"]
  subnet_id = aws_subnet.private[0].id
  security_groups = [aws_security_group.sg[each.key].id]
#   to stop recreating an instance whenever there are any update/changes
#   lifecycle {
#     prevent_destroy = true
#   }
  root_block_device {
    encrypted = true
    kms_key_id = var.kms_key_id

  }
  tags = {
    Name = each.key
  }
}
