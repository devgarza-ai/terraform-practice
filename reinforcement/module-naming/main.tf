module "naming" {
  source      = "./modules/naming"
  environment = "dev"
  project     = "cloudops"
}

output "resource_prefix" {
  value = module.naming.prefix
}
