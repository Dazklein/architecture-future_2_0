output "instance_ip" {
    value = data.yandex_compute_image.ubuntu.id
    description = "Public IP of the instance"
}