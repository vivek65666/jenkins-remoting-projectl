# Jenkins Remoting Project

This project demonstrates how to set up Jenkins Remoting to connect remote Jenkins nodes (agents), distribute build loads, and improve security using node isolation.

## ✅ Objectives

- Set up Jenkins Master-Agent architecture
- Run jobs on remote nodes with different architectures
- Improve Jenkins security by isolating nodes
- Gain hands-on experience with Jenkins' remote execution capabilities

## 📁 Project Structure

```
jenkins-remoting-project/
├── README.md
├── agent-setup.sh
├── jenkins-agent-config.txt
└── screenshots/
```

## 🚀 How It Works

1. Jenkins Master is installed and running on the main server.
2. Jenkins Agent is set up on a separate machine with Java installed.
3. The master connects to the agent via `agent.jar` using JNLP or SSH.
4. Jobs are configured to run on the agent by using **labels**.
5. Build execution is distributed across machines securely.

## 🔐 Security Best Practices

- Use separate user accounts for agents
- Restrict agent access to only Jenkins master
- Use firewalls and private key authentication

## 📂 Files

- `agent-setup.sh`: Shell script to install Java and run the agent
- `jenkins-agent-config.txt`: Notes and command references
- `screenshots/`: Optional directory for screenshots

## 🧪 Example

Create a freestyle Jenkins job:
- Restrict build to label `remote`
- Add a shell step: `echo "Running on Agent"`

## 📸 Screenshots (Optional)

You can capture:
- Jenkins Master Node configuration
- Agent connection page
- Sample build output
