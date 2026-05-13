resource "aws_instance" "instance" {
  for_each = var.components
  ami           = var.ami
  instance_type = each.value["instance_type"]

#   security_groups = [aws_security_group.sg[each.key].id]
  vpc_security_group_ids = ["allow-all" ]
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
