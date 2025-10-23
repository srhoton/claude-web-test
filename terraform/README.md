# Terraform Infrastructure - AWS Kinesis Data Firehose

This Terraform configuration creates an AWS Kinesis Data Firehose delivery stream for the ingestion pipeline.

## Resources Created

- **Kinesis Data Firehose Delivery Stream**: Main stream for data ingestion
- **S3 Bucket**: Destination bucket for delivered data with versioning enabled
- **IAM Role**: Service role for Firehose with permissions to write to S3

## Configuration

The Firehose stream is configured with:
- Region: `us-east-1` (default)
- Destination: Extended S3
- Compression: GZIP (default)
- Buffer size: 5 MB (default)
- Buffer interval: 300 seconds (default)

## Usage

### Initialize Terraform

```bash
cd terraform
terraform init
```

### Plan Changes

```bash
terraform plan
```

### Apply Configuration

```bash
terraform apply
```

### Destroy Resources

```bash
terraform destroy
```

## Customization

You can customize the configuration by creating a `terraform.tfvars` file:

```hcl
aws_region              = "us-east-1"
firehose_stream_name    = "my-custom-stream"
firehose_bucket_name    = "my-custom-bucket"
buffer_size_mb          = 5
buffer_interval_seconds = 300
compression_format      = "GZIP"
s3_prefix              = "data/"
s3_error_prefix        = "errors/"
```

## Outputs

After applying, the following outputs are available:
- `firehose_stream_name`: Name of the created Firehose stream
- `firehose_stream_arn`: ARN of the Firehose stream
- `destination_bucket_name`: Name of the S3 destination bucket
- `destination_bucket_arn`: ARN of the S3 bucket
- `firehose_role_arn`: ARN of the IAM role

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0
- AWS provider ~> 5.0
