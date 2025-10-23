variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "firehose_stream_name" {
  description = "Name of the Kinesis Firehose delivery stream"
  type        = string
  default     = "ingestion-firehose-stream"
}

variable "firehose_bucket_name" {
  description = "Name of the S3 bucket for Firehose destination"
  type        = string
  default     = "ingestion-firehose-data"
}

variable "buffer_size_mb" {
  description = "Buffer size in MB before Firehose delivers data to S3"
  type        = number
  default     = 5
}

variable "buffer_interval_seconds" {
  description = "Buffer interval in seconds before Firehose delivers data to S3"
  type        = number
  default     = 300
}

variable "compression_format" {
  description = "Compression format for data in S3"
  type        = string
  default     = "GZIP"
}

variable "s3_prefix" {
  description = "S3 prefix for delivered data"
  type        = string
  default     = "data/"
}

variable "s3_error_prefix" {
  description = "S3 prefix for error data"
  type        = string
  default     = "errors/"
}
