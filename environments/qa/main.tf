module "serviceplan" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-app-service-plan.git"

  depends_on = [module.rg]

  plan_services = var.plan_services
}