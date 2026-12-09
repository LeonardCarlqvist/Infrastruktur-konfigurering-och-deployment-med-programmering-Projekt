
#Berättar att vi använder "local"-providern (skapar filen på datorn)
terraform {
    required_providers {
      local = {
        source = "hashicorp/local"
      }
    }
}

#Variabel: namnet på tjänsten vi vill kontrollera
variable "service_name" {
    default = "Spooler"
}

#Resurs: Terraform skapar en config-fil (och mappen den ligger i)
resource "local_file" "config" {
    filename = "${path.module}/../output/config.json"
    content = jsonencode({ service_name = var.service_name })
}

#Output: visar var filen skapades
output "config_path" {
    value = local_file.config.filename
}