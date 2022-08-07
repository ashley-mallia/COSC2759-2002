# Lecture 10

## Rolling

```
watch -n 0.5 kubectl get pods --show-labels 

image is blue

kubectl apply -f service.yml 
kubectl apply -f deployment.yml 

change to image green

kubectl apply -f deployment.yml 

- you will see the rolling deployment change

kubectl delete -f deployment.yml
kubectl delete services app
```

## Blue / Green

```
kubectl config set-context --current --namespace=demo 

kubectl apply -f deployment-stable.yml
kubectl apply -f deployment-latest.yml

service is blue
kubectl apply -f service.yml && kubectl get service
change service to green
kubectl apply -f service.yml && kubectl get service

kubectl delete deployment app-v1 app-v2
kubectl delete services app


```

## Canary

```
kubectl apply -f service.yml 
kubectl apply -f deployment-stable.yml
kubectl apply -f deployment-latest.yml

change latest to 1
change stable to 9
kubectl apply -f deployment-stable.yml
kubectl apply -f deployment-latest.yml

kubectl get service

kubectl delete deployment app-v1 app-v2
kubectl delete services app



```

