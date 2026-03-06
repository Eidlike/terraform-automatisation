variable "docker_image_name" {
  description = "Nom de l'image Docker"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Nom du conteneur"
  type        = string
  default     = "nginx"
}

variable "internal_port" {
  description = "Port interne du conteneur"
  type        = number
  default     = 80
}

variable "external_port" {
  description = "Port exposé sur la machine"
  type        = number
  default     = 8080
}

variable "client_count" {
  description = "Nombre de conteneurs client"
  type        = number
  default     = 3
}

variable "server_names" {
  description = "Liste des noms des serveurs clients"
  type        = list(string)

  default = [
    "serv1",
    "serv2",
    "serv3"
  ]
}


variable "machines" {
  description = "Liste des machines virtuelles à déployer"

  type = list(object({
    name      = string
    vcpu      = number
    disk_size = number
    region    = string
  }))

  default = [
    {
      name      = "test-vm"
      vcpu      = 2
      disk_size = 18    # volontairement invalide
      region    = "eu-west-1"
    }
  ]

  validation {
    condition = alltrue([
      for m in var.machines :
      m.vcpu >= 2 && m.vcpu <= 64 &&
      m.disk_size >= 20 &&
      contains(["eu-west-1", "us-east-1", "ap-southeast-1"], m.region)
    ])

    error_message = "Chaque machine doit avoir vcpu entre 2 et 64, disk_size >= 20 et une region parmi: eu-west-1, us-east-1, ap-southeast-1."
  }
}
