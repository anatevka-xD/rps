FROM swift:noble

ARG USERNAME=vscode
ARG USER_UID=1000
ARG USER_GID=$USER_UID

# Create the user
RUN useradd --non-unique --uid $USER_UID --gid $USER_GID -m $USERNAME

# Set the default user.
USER $USERNAME

# Print Installed Swift Version
RUN swift --version

