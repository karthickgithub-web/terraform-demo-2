variable "ssh_key" {
  description = "Provides Custom Public SSH Key"
  type        = string
  sensitive   = true
}
variable "project" {
  description = "Project tag for AWS resources"
  type        = string
}
variable "lab_id" {
  description = "Unique lab identifier for the Terraform Lab"
  type        = string

}
variable "instance_type" {
  description = "Instance type for the EC2 instance"
  type        = string

}
