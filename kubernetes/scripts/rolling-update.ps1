$ENV:KUBECONFIG="$HOME\.kube\marceldempers-v3"

kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "su steam -c 'arkmanager saveworld @all'"
kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "su steam -c 'arkmanager backup @all'"
kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "su steam -c 'arkmanager stop @all'"

kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "arkmanager update @extinction"

kubectl -n arkmanager delete po arkmanager-0

kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "su steam -c 'arkmanager status @all'"

#kubectl -n arkmanager exec -it arkmanager-0 -- bash -c "su steam arkmanager notify running"