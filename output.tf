#output "public_ip" {
 # value = aws_instance.myec2.public_ip
#}

#output "private_ip" {
 # value = aws_instance.myec2.private_ip
#}

#output "dns_name" {
 # value = aws_instance.myec2.public_dns
#}

output "public_ip" {
    value = [
        for instance in aws_instance.myec2 : instance.public_ip
    ]
}