resource "aws_instance" "web" {
  ami                         = "ami-08982f1c5bf93d976"
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public.id
  security_groups             = [aws_security_group.web_sg.id]
  associate_public_ip_address = true
  tags = { Name = "Web-Server" }
}

resource "aws_instance" "app" {
  ami           = "ami-08982f1c5bf93d976"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.private.id
  security_groups = [aws_security_group.web_sg.id]
  tags = { Name = "App-Server" }
}