terraform {
  required_providers {
    hashicups = {
      source = "hashicorp.com/edu/hashicups"
    }
  }
  required_version = ">= 1.1.0"
}

provider "hashicups" {
  host     = "http://localhost:19090"
  username = "education"
  password = "test123"
}

// 1. Datasource to fetch all coffees
# data "hashicups_coffees" "edu" {}

# output "first_coffee_info" {
#   value = {
#     name        = data.hashicups_coffees.edu.coffees[0].name
#     description = data.hashicups_coffees.edu.coffees[0].description
#   }
# }

// 2. Resource to create an order
# resource "hashicups_order" "edu" {
#   items = [{
#     coffee = {
#       id = 3
#     }
#     quantity = 2
#     }, {
#     coffee = {
#       id = 1
#     }
#     quantity = 2
#     }
#   ]
# }

# output "edu_order" {
#   value = hashicups_order.edu
# }

// 3. Update an order
# resource "hashicups_order" "edu" {
#   items = [{
#     coffee = {
#       id = 3
#     }
#     quantity = 3
#     },
#     {
#       coffee = {
#         id = 2
#       }
#       quantity = 4
#   }]
# }

// 4. Compute tax

output "total_price" {
  value = provider::hashicups::compute_tax(5.00, 0.085)
}


