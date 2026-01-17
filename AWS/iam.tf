#Creacion de grupo IAM 
resource "aws_iam_group" "group_id" {
  name = "iamgroup_kareem"
}


#Terraform iam policy - List EC2

resource "aws_iam_policy" "permission" {
  name        = "iampolicy_john"
  path        = "/"
  description = "Describe EC2"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

