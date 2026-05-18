# Basic System Configuration with Ansible

This project contains Ansible playbooks to automate foundational system administration tasks on Linux systems. It serves as a practical introduction to configuration management and automation workflows.

## Files in this Project

*   **`basic_setup.yml`**: The main Ansible playbook containing the automation logic.
*   **`inventory.ini`**: The inventory file defining the target machines.

## Automation Workflows & Configuration Management Concepts

This playbook demonstrates several key concepts of Infrastructure as Code (IaC) and configuration management:

### 1. Idempotency
Ansible tasks are designed to be **idempotent**. This means you can run the playbook multiple times safely. If a package is already installed, or a user already exists, Ansible will recognize the desired state is already met and will *not* make any changes. This is a core principle of reliable automation.

### 2. Declarative Syntax
Instead of writing procedural scripts (e.g., "run `apt-get install nginx`, check for errors, etc."), Ansible uses a **declarative** approach. You define the *desired state* of the system (e.g., "nginx should be installed and running"), and Ansible figures out how to achieve that state using its built-in modules.

### 3. Modules
Ansible relies on modules to interact with the system. This playbook uses three fundamental modules:
*   `ansible.builtin.package`: Abstracts underlying package managers (`apt` on Debian/Ubuntu, `yum`/`dnf` on RHEL/CentOS).
*   `ansible.builtin.user`: Manages OS user accounts.
*   `ansible.builtin.service`: Manages system services (like starting/stopping `systemd` services).

### 4. Privilege Escalation (`become: yes`)
System configuration tasks (installing software, creating users) require root privileges. The `become: yes` directive tells Ansible to use `sudo` to execute these tasks.

### 5. Variables and Loops
The playbook uses `vars` to define configuration data (like a list of packages) separately from the tasks. The `loop` keyword iterates over these variables, keeping the code DRY (Don't Repeat Yourself) and easy to maintain.

## How to Run

1.  **Update the Inventory**: Edit `inventory.ini` to replace `localhost` with the IP addresses or hostnames of your actual Linux servers. Make sure you have SSH access to those servers.
2.  **Execute the Playbook**: Open your terminal and run the following command:

    ```bash
    ansible-playbook -i inventory.ini basic_setup.yml -K
    ```
    *(The `-K` flag prompts for the sudo password on the target machine, which is required for the `become: yes` directive).*
