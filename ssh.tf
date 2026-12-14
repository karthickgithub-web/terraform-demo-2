resource "aws_key_pair" "ssh_key" {
  key_name   = "${var.lab_id}-keypair"
  public_key = var.ssh_key

  tags = {
    project = var.project
    ID      = var.lab_id
  }

}