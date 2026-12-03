# Kubernetes Cheat Sheet: Pods, Nodes, and Labels

## 1. Node Commands
```bash
# List all nodes in the cluster
kubectl get nodes

# List nodes with extra details (Internal/External IP, OS, Kernel, Container Runtime)
kubectl get nodes -o wide

# Inspect detailed info, resource capacity, and events for a specific node
kubectl describe node <node-name>

# Check CPU and memory usage of nodes (requires metrics-server)
kubectl top nodes

# Mark a node as unschedulable (maintenance mode)
kubectl cordon <node-name>

# Safely evict pods from a node before maintenance
kubectl drain <node-name> --ignore-daemonsets --delete-emptydir-data

# Allow pods to be scheduled on the node again
kubectl uncordon <node-name>
```

---

## 2. Pod Commands
```bash
# List all pods in the current namespace
kubectl get pods

# List pods with IP addresses and assigned node names
kubectl get pods -o wide

# List pods across all namespaces
kubectl get pods -A

# Create a quick Pod imperatively without a YAML file
kubectl run mypod --image=nginx --port=80

# Generate a Pod YAML template without creating it (dry-run)
kubectl run mypod --image=nginx --dry-run=client -o yaml > pod.yaml

# Apply/create a Pod from a YAML file
kubectl apply -f pod.yaml

# View full details, container status, and troubleshooting events for a Pod
kubectl describe pod <pod-name>

# View container logs (add -f to stream live logs)
kubectl logs <pod-name>
kubectl logs -f <pod-name>

# Open an interactive shell inside a running Pod
kubectl exec -it <pod-name> -- /bin/bash

# Check CPU and memory usage of pods
kubectl top pods

# Delete a Pod by name or by YAML file
kubectl delete pod <pod-name>
kubectl delete -f pod.yaml
```

---

## 3. Label & Selector Commands
```bash
# Show all labels attached to Pods or Nodes
kubectl get pods --show-labels
kubectl get nodes --show-labels

# Display specific label values as columns
kubectl get pods -L env,tier

# Add a new label to a Pod or Node
kubectl label pod <pod-name> env=dev
kubectl label node <node-name> disktype=ssd

# Overwrite/update an existing label value
kubectl label pod <pod-name> env=prod --overwrite

# Remove a label (use a minus sign '-' at the end of the key)
kubectl label pod <pod-name> env-
kubectl label node <node-name> disktype-

# Filter Pods using equality-based selectors (=, ==, !=)
kubectl get pods -l env=dev
kubectl get pods -l 'env!=prod'
kubectl get pods -l env=dev,tier=frontend

# Filter Pods using set-based selectors (in, notin)
kubectl get pods -l 'env in (dev, qa)'
kubectl get pods -l 'env notin (prod)'

# Delete all Pods matching a specific label
kubectl delete pods -l env=dev
```
