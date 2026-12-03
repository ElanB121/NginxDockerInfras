# Nginx + Alpine Linux Terraform-Managed Infrastructure
This project uses HashiCorp Terraform to manage an nginx and Alpine Linux Docker containers and a defined container network.
Applying the Terraform infrastructure creates first the nginx container with a bind-mount custom index.html, then Alpine Linux container that is used to validate the existance of the nginx server.

# Validating the Infrastructure
Use the included test shell script by running "sh test.sh". If the http call has exit code 0, it will "Pass", otherwise, it will "Fail"

Alternatively, the Terraform .tf file supports automatic testing with the action block. Uncommenting the lifecycle and action blocks and applying the infrastructure will print out the index.html file if it exists.
