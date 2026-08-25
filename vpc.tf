resource "aws_vpc" "test_vpc" {
  cidr_block = "20.0.0.0/20"
  tags = {
    Name = "test_vpc"
  }
}

resource "aws_subnet" "pubsub01" {
  vpc_id                  = aws_vpc.test_vpc.id
  cidr_block              = "20.0.1.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true
  tags = {
    Name = "test_pub_dev_01"
  }
}

resource "aws_subnet" "pubsub02" {
  vpc_id                  = aws_vpc.test_vpc.id
  cidr_block              = "20.0.2.0/24"
  availability_zone       = "us-west-2b"
  map_public_ip_on_launch = true
  tags = {
    Name = "test_pub_dev_02"
  }
}

resource "aws_subnet" "prisub01" {
  vpc_id                  = aws_vpc.test_vpc.id
  cidr_block              = "20.0.3.0/24"
  availability_zone       = "us-west-2a"
  tags = {
    Name = "test_pri_dev_01"
  }
}


resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.test_vpc.id
}

resource "aws_route_table" "pubroute" {
  vpc_id = aws_vpc.test_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet_gateway.id
  }
}

resource "aws_route_table_association" "routeassoc1" {
  route_table_id = aws_route_table.pubroute.id
  subnet_id      = aws_subnet.pubsub01.id
}

resource "aws_route_table_association" "routeassoc2" {
  route_table_id = aws_route_table.pubroute.id
  subnet_id      = aws_subnet.pubsub02.id
}