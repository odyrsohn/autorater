variable "aws_region" {
  description = "Deployment region"
  type        = string
  default     = "us-east-1"
}

variable "app_name" {
  description = "app:name default tag"
  type        = string
  default     = "autorater"
}

variable "project_name" {
  description = "app:projectName default tag"
  type        = string
  default     = "eval-mining-autorater"
}

variable "component" {
  description = "app:component default tag"
  type        = string
  default     = "evaluation-pipeline"
}

variable "team_name" {
  description = "app:teamName default tag"
  type        = string
  default     = "mlops-platform"
}

variable "env" {
  description = "app:env default tag (dev|staging|prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "env must be dev, staging or prod."
  }
}

variable "vpc_subnet_ids" {
  description = "Private subnets for Fargate tasks"
  type        = list(string)
}

variable "vpc_security_group_ids" {
  description = "Security groups for Fargate tasks"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC housing the Fargate tasks, needed for the Cloud Map private DNS namespace"
  type        = string
}

variable "enable_service_discovery" {
  description = "Create the Cloud Map private DNS namespace the miner uses to reach the alerting service ($0.50/month hosted zone). Unset = off in dev, on elsewhere. Alerts are not delivered while it is off."
  type        = bool
  default     = null
}

variable "enable_customer_managed_key" {
  description = "Encrypt the results bucket with a dedicated KMS key ($1/month) instead of the free AWS-managed aws/s3 key. Unset = off in dev, on elsewhere."
  type        = bool
  default     = null
}

variable "miner_schedule" {
  description = "EventBridge cron/rate expression triggering the mining sweep"
  type        = string
  default     = "rate(15 minutes)"
}

variable "miner_schedule_enabled" {
  description = "Whether the EventBridge rule fires automatically. Set false to require a manual `aws stepfunctions start-execution` (dev cost control)."
  type        = bool
  default     = true
}

variable "data_lake_bucket" {
  description = "Ingestion data lake the miner polls (from the ingestion stack)"
  type        = string
}

variable "judge_model" {
  description = "OpenRouter model id for the LLM-as-Judge (switch providers by changing this)"
  type        = string
  default     = "anthropic/claude-sonnet-5"
}

variable "judge_reasoning_effort" {
  description = "Reasoning effort passed to the judge model (low|medium|high) where the model supports it"
  type        = string
  default     = "medium"
}

variable "image_tag" {
  description = "Tag CI pushes to ECR (github.sha) and the task definitions reference. Defaults to \"latest\" only for a first bootstrap apply before any image exists — CI always passes the actual sha."
  type        = string
  default     = "latest"
}
