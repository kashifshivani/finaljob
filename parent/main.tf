module "rg1" {
    source = "../child/rg"
    rg_name = "kash111"
    location = "westus"
}


module "sa" {
    source ="../child/sa"
    depends_on = [ module.rg1 ]
    storage_name = "kashstac111"
    rg_name = "kash111"
    location = "westus"
    account_tier = "Standard"
    account_replication_type = "GRS"

  
}