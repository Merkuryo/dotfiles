# DevOps-focused aliases
# Sourced by ~/.zshrc

# ── General ───────────────────────────────────────────────
alias ll='ls -lah --color=auto'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias mkdir='mkdir -pv'
alias df='df -h'
alias du='du -sh'
alias free='free -h'

# ── Git ───────────────────────────────────────────────────
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit -m'
alias gca='git commit --amend --no-edit'
alias gp='git push'
alias gpu='git pull --rebase'
alias glog='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gds='git diff --staged'
alias gco='git checkout'
alias gb='git branch -vv'
alias gclean='git clean -fd'

# ── Docker ────────────────────────────────────────────────
alias d='docker'
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dimg='docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"'
alias dexec='docker exec -it'
alias dprune='docker system prune -af --volumes'
alias dstats='docker stats --no-trunc'

# ── Kubernetes ────────────────────────────────────────────
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgpa='kubectl get pods -A'
alias kgn='kubectl get nodes -o wide'
alias kgs='kubectl get svc'
alias kgd='kubectl get deploy'
alias kd='kubectl describe'
alias kdp='kubectl describe pod'
alias kl='kubectl logs -f'
alias ke='kubectl exec -it'
alias kctx='kubectl config use-context'
alias kns='kubectl config set-context --current --namespace'
alias kroll='kubectl rollout restart deployment'
alias kwatch='watch -n2 kubectl get pods'

# ── Terraform ─────────────────────────────────────────────
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfaa='terraform apply -auto-approve'
alias tfd='terraform destroy'
alias tfo='terraform output'
alias tfs='terraform state list'
alias tfv='terraform validate'
alias tff='terraform fmt -recursive'

# ── Helm ──────────────────────────────────────────────────
alias h='helm'
alias hls='helm list -A'
alias hup='helm upgrade --install'
alias hrep='helm repo update'

# ── System ────────────────────────────────────────────────
alias ports='ss -tlnp'
alias listening='ss -tlnp | grep LISTEN'
alias myip='curl -s ifconfig.me'
alias localip='hostname -I | awk "{print \$1}"'
alias reload='source ~/.zshrc'
alias path='echo $PATH | tr ":" "\n"'
alias top='htop 2>/dev/null || top'
alias syslog='journalctl -f'
