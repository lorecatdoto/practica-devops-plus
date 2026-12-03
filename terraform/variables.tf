variable "location" {
  type    = string
  default = "eastus2"
}

variable "prefix" {
  type    = string
  default = "practica"
}

variable "acr_name" {
  type        = string
  description = "Único en todo Azure: solo minúsculas y números"
}