variable "aws_region" {
  description = "AWS-alue, jonne infrastruktuuri luodaan"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2-instanssin tyyppi"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "AWS SSH-avainparin nimi"
  type        = string
  default     = "vockey"
}

variable "app_port" {
  description = "Sovelluksen käyttämä portti"
  type        = number
  default     = 80
}

variable "docker_image" {
  description = "Ajettava Docker-kuva"
  type        = string
  default     = "nginx:latest"
}
