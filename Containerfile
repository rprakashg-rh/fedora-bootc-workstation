ARG baseimage=quay.io/fedora/fedora-bootc:42

FROM $baseimage

# Add the packages for the standard GNOME Workstation environment.
# Note: You can customize this package list as needed.
RUN dnf install -y @workstation-product-environment

# Remove temporary files to reduce the final image size.
RUN dnf clean all

# Run the bootc lint command to check for common issues.
RUN bootc container lint


