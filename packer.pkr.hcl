packer {
    required_plugins {
        docker = {
            version = ">= 1.0.0"
            source = "github.com/hashicorp/docker"
        }
        ansible = {
            source = "github.com/hashicorp/ansible
        }
    }
}

source "docker" "voting_app" {
    image = "python:3.11-slim"
    commit = true
    changes = [
        WORKDIR \"/app\"
        CMD ["python", "./main.py"]
    ]
}

build {
    source = ["docker.voting_app"]

    provisioner "ansible" {
        playbook_file = ""
    }
}

