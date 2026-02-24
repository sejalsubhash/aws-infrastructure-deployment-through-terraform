variable "region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-2"
}

variable "availability_zones" {
  description = "List of Availability Zones"
  type        = list(string)
  default     = ["us-east-2a", "us-east-2b"]
}
