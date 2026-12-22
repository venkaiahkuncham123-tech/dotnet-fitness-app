output "vpc_id" {
    value = aws_vpc.test_vpc.owner_id 
}
output "vpc_region" { 
    value = aws_vpc.test_vpc.region       
}
output "pub_subnet_id" {
    value = aws_subnet.public_subnet.id     
}
output "private_subnet" {
    value = aws_subnet.pvt_subnet.id  
}
output "pub_subnet_cidr" {
    value = aws_subnet.public_subnet.cidr_block  
}
output "private_subnet_cidr" {
    value = aws_subnet.pvt_subnet.cidr_block  
}
/* output "existing_vpc" {
  value = data.aws_vpc.vpc.id
  }  */
  





