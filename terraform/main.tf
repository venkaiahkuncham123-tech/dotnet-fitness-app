/* data "aws_vpc" "vpc" {
    filter {   
        name = "tag: Name"
        values = ["my-vpc-ap-southeast-1"]
    }
}
*/
data "aws_availability_zones" "az"{
    state = "available"

}
resource "aws_vpc" "test_vpc" {
    cidr_block = var.vpc_cidr
    tags = {
      Name = "github-vpc"
    }
  
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.test_vpc.id
    tags ={
        Name = "github-igw"
    }
  
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.test_vpc.id
    cidr_block = cidrsubnet(var.vpc_cidr , 8 ,1)
    availability_zone = data.aws_availability_zones.az.names[0]
    map_public_ip_on_launch = true
    tags = {
        Name = "github-vpc-pub-subnet"
    }
}
resource "aws_subnet" "pvt_subnet" {
    vpc_id = aws_vpc.test_vpc.id
    cidr_block = cidrsubnet(var.vpc_cidr, 8 ,2)
    availability_zone = data.aws_availability_zones.az.names[1]
    tags ={
        Name = "github-vpc-private-subnet"
    }
}
resource "aws_route_table" "public_route" {
    vpc_id = data.aws_vpc.vpc.id
    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
      Name = "githun-public_rt"
    }
  
}
resource "aws_route_table" "private_rt" {
    vpc_id = data.aws_vpc.vpc.id
    route {
        cidr_block = "0.0.0.0/0"
    }
  
}

resource "aws_route_table_association" "public_rt_assoc" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_route.id
  
}

resource "aws_route_table_association" "pvt_rt_assoc" {
    subnet_id = aws_subnet.pvt_subnet.id
    route_table_id = aws_route_table.private_rt.id
}
