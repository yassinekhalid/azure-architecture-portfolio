variable "alert_email" {
  description = "Adresse mail, qui reçoit les alertes de budget"
  type        = string
}

variable "budget_amount" {
  description = "Budget mensuel, dans la devise de facturation de l'abonnement"
  type        = number
  default     = 5
}