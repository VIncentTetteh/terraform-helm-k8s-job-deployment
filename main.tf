resource "helm_release" "jobs-deployment" {
    name = "${var.application_name}"
    chart = "./jobs-chart"
    namespace = "${var.application_name}"
    create_namespace = true
    version = "0.1.0"
    wait = "true"
    timeout = 1000

    set {
      name = "image.repository"
      value = "${var.image_repository}"
    }

    set {
      name = "image.tag"
      value = "${var.image_tag}"
    }

    set {
      name = "secret.MYSQL_HOST"
      value = "${var.db_host}"
    }

    set {
      name = "secret.MYSQL_USER"
      value = "${var.db_user}"
    }

    set {
      name = "secret.MYSQL_PASSWORD"
      value = "${var.db_password}"
    }
  

    set {
      name = "jobName"
      value = "${var.application_name}-job"
    }

    set {
      name = "secret.MYSQL_DATABASE_NAME"
      value = "${var.db_name}"
    }

    set {
      name = "secret.MYSQL_PORT"
      value = "${var.db_port}"
    }
    
    set {
      name  = "command"
      value = jsonencode(var.command)
    }


    values = [
        "${file("jobs-chart/values.yaml")}"
    ]
    
}