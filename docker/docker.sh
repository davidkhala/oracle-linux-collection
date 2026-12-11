install() {
    sudo yum erase -y podman buildah
    sudo dnf config-manager --add-repo=https://download.docker.com/linux/centos/docker-ce.repo
    sudo dnf install -y docker-ce
}
uninstall() {
    sudo yum erase -y docker-ce
    sudo rm /etc/yum.repos.d/docker-ce.repo
    sudo yum install -y podman buildah
}
login-OCR() {
    # login to Oracle Container Registry
    curl https://raw.githubusercontent.com/davidkhala/docker-manager/refs/heads/master/cli/bash/login.sh | bash -s ocr
    
}
$@
