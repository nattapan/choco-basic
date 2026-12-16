nvidia-smi --query-compute-apps=pid,used_memory --format=csv,noheader | while IFS=, read -r pid mem; do
  cid=$(cat /proc/$pid/cgroup 2>/dev/null | grep -oE '[0-9a-f]{64}' | head -n1)
  if [ -n "$cid" ]; then
    cname=$(docker inspect --format '{{.Name}}' "$cid" 2>/dev/null | sed 's/^\///')
    echo "PID: $pid | VRAM: $mem | Container: ${cname:-$cid}"
  else
    echo "PID: $pid | VRAM: $mem | Host Process ($(ps -p $pid -o comm=))"
  fi
done
