history
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
aws --version
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/linux/amd64/kubectl
chmod +x ./kubectl
mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
kubectl version
ARCH=amd64
history
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check
ls -a
ls -i
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check
tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz
sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl
ekctl version
eksctl version
ls
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
kubectl get nodes
eksctl delete cluster tridev --region ap-south-1
kubectl get nodes
ls
kubectl get pods
kubectl get all
kubectl get pods -o wide
eksctl delete cluster tridev --region ap-south-1
exit
ls
kubectl delete pod testpod
kubectl delete pod testpod1
kubectl delete pod testpod2
kubectl delete pod testpod3
kubectl delete pod testpod4
ls
exit
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
kubectl get all
kubectl get nodes
ls
vi pod1.yml
kubectl get pods -o wide
kubectl get pods
vi pod1.yml
kubectl apply -f pod1.yml
kubectl get pods
kubectl describe pod/testpods
kubectl describe pod/testpod
kubectl get all
kubectl log -f testpod
kubectl logs -f testpod
vi pod2.yml
kubectl apply -f pod2.yml
kubectl exec testpod2 --cat /etc/os-release
kubectl exec testpod2 -- cat /etc/os-release
kubectl exec testpod2 -it --/bin/bash
kubectl exec testpod2 -it -- /bin/bash
kubectl get all
ls
vi pod3.yml
kubectl apply -f pod3.yml
kubectl exec testpod3 -c c01 -- cat /etc/os-release
vi pod4.yml
kubectl apply -f pod4.yml
kubectl get nodes
kubectl get all
kubectl exec testpod4 -- env
kudectl exec testpod4 -it -- /bin/bash
kubectl exec testpod4 -it -- /bin/bash
ls
eksctl delete cluster tridev --region ap-south-1
exit
ls
kubectl get nodes
vi pod5.ym
vi pod5.yml
kubectl apply -f pod5.yml
vi pod5.yml
kubectl apply -f pod5.yml
kubectl get pods
kubectl get pods --show-labels
kubectl get pods labelspod1 course-
kubectl get pods labelspod1 course=devops
kubectl label pods labelspod1 course=devops
kubectl get pods --show-labels
kubectl label pods labelspod1 course-
kubectl get pods --show-labels
kubectl get pods -l class=kubernetes
kubectl get pods -l class=ansible
kubectl delete pod -l day=fri
vi pod6.yml
kubectl apply -f pod6.yml
kubectl get pods
kubectl apply -f pod5.yml
kubectl apply -f pod6.yml
kubetl get pods
kubectl get pods
kubectl get pods -l day=fri
kubectl get pods -l day!=fri

kubectl get pods -l day 
kubectl get pods -l day≠fri
kubectl get pods -l 'day in (fri,sun)'
kubectl get pods -l 'day notin (fri,sun)'
kubectl delete pods -l 'day in (fri, sat)'
vi nodelabel.yml

kubectl apply -f nodelabel.yml
vi nodelabel.yml
kubectl apply -f nodelabel.yml
kubectl get pods
kubectl get nodes
kubectl label nodes ip-192-168-0-191.ap-south-1.compute.internal mynode=tiru
kubectl get pods
kubectl delete pod nodelabelpod
kubectl label node ip-192-168-0-191.ap-south-1.compute.internal mynode-
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
vi rc.yml
kubectl apply -f rc.yml
vi rc.yml
kubectl apply -f rc.yml
vi rc.yml
kubectl apply -f rc.yml
kubectl get nodes
kubectl get all
kubectl get rc
kubectl descibe rc myreplicationcontroller
kubectl describe rc myreplicationcontroller
kubectl describe rc myreplicationcontroller-scvnw
kubectl get all
kubectl delete pod myreplicationcontroller-8ckt8
kubectl get all
kubectl delete pod myreplicationcontroller-vv767
kubectl get all
kubectl scale --replicas=1 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl scale --replicas=3 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl scale --replicas=1 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl delete -f rc.yml
ls
kubectl get all
vi rs.yml
kubectl apply -f rs.yml
vi rs.yml
kubectl apply -f rs.yml
kubectl get al
kubectl get all
kubectl get pods
kubectl delete pod myreplicaset-6ch66
kubectl get pods
kubectl get all
kubectl scale --replicas=1 replicaset.apps/myreplicaset
kubectl get all
kubectl scale --replicas=4 replicaset.apps/myreplicaset
kubectl get all
kubectl scale --replicas=2 replicaset.apps/myreplicaset
kubectl get all
kubectl delete -f rs.yml
cat rs.yml
vi rs.yml
ls
vi deployments.yml
kubectl apply -f deployment.ylm
kubectl apply -f deployments.yml
vi deployments.yml
kubectl apply -f deployments.yml
kubectl get all
kubectl logs -f mydeployments-f654cf58f-hmnqn
vi deployments.yml
kubectl apply -f deployments.yml
kubectl rollout undo deploy/mydeployments
kubectl get all
kubctl logs -f pod/mydeployments-f654cf58f-f6hm4
eksctl delete cluster tridev --region ap-south-1
exit
ls
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
kubectl get all
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml
kubectl get all
kubectl get pods -o wide
curl 192.168.20.100:80
kubectl get pods
kubectl get pods -o wide
kubctl delete pod mydeployments-fd788cd96-5dxs2
kubectl delete pod mydeployments-fd788cd96-5dxs2
kubectl get pods -o wide
ls
vi service.yml
kubectl apply -f service.yml
vi service.yml
kubectl apply -f service.yml
kubectl get all
kubectl get pods -o wide
kubectl delete pod mydeployments-fd788cd96-b77r5
kubectl delete pod mydeployments-fd788cd96-zt7z6
kubectl get pods -o wide
kubectl get all
kubectl delete -f service.yml
kubectl delete -f deployhttpd.yml
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml
kubcetl get alla
kubcetl get all
kubectl get all
kubectl get pods -o wide
vi service.yml
kubectl apply -f service.yml
kubectl get all
kubectl delete -f deployhttpd.yml
kubectl delete -f service.yml
kubectl get pods -o wide
kubectl get all
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml
kubectl get all
kubectl delete -f deployhttpd.yml
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml
kubectl get all
kubectl get pods -o wide
vi service.yml
kubectl apply -f service.yml
kubectl get all
kubectl delete pod mydeployments-fd788cd96-5vnwn
kubectl delete pod mydeployments-fd788cd96-dhqbq
kubectl delete pod mydeployments-fd788cd96-k5rkw
kubectl delete pod mydeployments-fd788cd96-mbklj
kubectl get all
kubectl scale --replicas=3 deploy/mydeployments
kubectl get all
kubectl scale --replicas=6 deploy/mydeployments
kubectl get all
kubectl get pods -o wide
kubectl get nodes
kubectl delete -f deployhttpd.yml
kubectl delete -f service.yml
kubetcl get all
kubectl get all
kubectl get pods -o wide
vi emptydir.yml
kubectl apply -f emptydir.yml
kubectl get all
kubectl descibe pods mypod
kubectl describe pods mypod
kubectl exec mypod -c c1 -it -- /bin/bash
kubectl exec mypod -c c2 -it -- /bin/bash
kubectl exec mypod -c c1 -it -- /bin/bash
kubectl delete -f emptydir.yml
exit
eksctl delete cluster tridev --region ap-south-1
ls
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
vi hostpath.yml
kubectl apply -f hostpath.yml
kubectl get all
kubectl get all -o wide
kubectl exec mypod -c c01 -it -- /bin/bash
kubectl delete -f hostpath.yml
vi myefspv.yml
kubectl apply -f myefspv.yml
kubctl get pv
kubectl get pv
vi myefspv.yml
vi efspvc.yml
cat efspvc.yml
vi efsdeploy.yml
kubectl apply -f efspvc.yml
kubectl apply -f efsdeploy.yml
kubectl get all
kubectl exec efspvdeploy-5d49ff8f6b-kqm8r -it -- /bin/bash
kubectl get all
kubectl delete pod efspvdeploy-5d49ff8f6b-kqm8r
kubectl get all
kubectl exec efspvdeploy-5d49ff8f6b-8jrhd -it -- /bin/bash
ls -l
kubectl delete -f efsdelpoy.yml
kubectl delete -f efsdeploy.yml
kubectl delete -f efspvs.yml
kubectl delete -f efspvc.yml
kubectl delete -f myefspv.yml
eksctl delete cluster tridev --region ap-south-1
EXIT
exit
ls
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
eksctl create cluster --name tridevm --region ap-south-1 --node-type t2.small
ls
echo "root" > username.txt
echo "password" > password.txt
ls
kubectl create secret denric mytestsecret --from-file=username.txt --from-file=passord.txt
kubectl create secret genric mytestsecret --from-file=username.txt --from-file=passord.txt
kubectl create secret genric mytestsecret --from-file=username.txt --from-file=password.txt
kubectl create secret generic my-best-secret --from-file=username.txt --from-file=password.txt
kubectl get secrets
kubectl describe secrets my-best-secret
vi volsecrets.yml
kubectl apply -f volsercrets.yml
vi volsecrets.yml
kubectl apply -f volsercrets.yml
vi volsecrets.yml
eksctl delete cluster tridevm --region ap-south-1
eksctl delete cluster tridev --region ap-south-1
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
git config --globle user.name "tiru1"
git --version
git init
git install -y
yum install git -y
git --version
    git config --global user.name "tiru1"
git config --global user.email "tiru1@gmail.com"
git init
git branch main
git branch -m
git branch -m main
git add .
git remote add origin https://github.com/Tirugit1/KubernetCluster.git
git branch -M main
git push -u origin main
git remote add origin https://github.com/Tirugit1/KubernetCluster.git
tirugit1@gmail.com
https://github.com/Tirugit1/KubernetCluster.git
git init
git remote add origin https://github.com/Tirugit1/KubernetCluster.git
git remote add origin https://github.com/Tirugit1/Kubernet.git
git add .
git commit "Tridev"
git commit -m "Tridev"
git remote add origin https://github.com/Tirugit1/Kubernet.git
git branch -M main
git push -u origin main
https://github.com/Tirugit1/Kubernet.git
git push -u origin main
git@github.com:Tirugit1/Kubernet.git
git remote add origin git@github.com:Tirugit1/Kubernet.git
git branch -M main
git push -u origin main
exit
ls
cd MyHPA/
ls
kubectl apply -f 02_Service.yml
kubectl apply -f 03_HPA.yml
vi 03_HPA.yml
kubectl apply -f 03_HPA.yml
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl run -i --tty load-generator --rm --image=busybox ---restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
exit 
eksctl delete cluster tridev --region ap-south-1
ls
exit
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
eksctl delete cluster tridev --region ap-south-1
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
kubectl get nodes
vi init.ylm
vi init.yml
kubectl apply -f init.yml
kubectl get pods
kubectl exec mypod -it -c c2 -- /bin/bash
kubectl delete -f init.yml
ls
kubectl get all
kubectl get nodes
kubectl top nodes
mkdir MyHPA
cd MuHPA/
cd MyHPA/
vi 01_Deployment.yml
vi 02_Service.yml
vi 03_HPA.yml
kubectl apply -f 01_Deployment.yml
vi 01_Deployment.yml
kubectl apply -f 01_Deployment.yml
kubectl apply -f 02_Service.yml
vi 02_Service.yml
kubectl apply -f 02_Service.yml
ls
vi service.yml
eksctl create cluster --name tridev --region ap-south-1 --node-type t2.small
ls
yum install git -y
curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/master/scripts/get-helm-3
chmod 700 get_helm.sh
./get_helm.sh
helm version
helm repo list
helm list
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo list
helm repo remove bitnami
helm repo add stabel https://charts.bitnami.com/bitnami
helm search repo jenkin
helm search repo mysql
helm install demo-mysql stabel/mysql
helm list
kubectl get all
helm pull stabel/mysql
ls
tar -xvzf mysql-14.0.3.tgz
ls
cd mysql/
ls
cd templates/
ls
helm list
cd ..
helm list
hel uninstall demo-mysql
helm uninstall demo-mysql
kubectl get all
vi deployhttpd.yml
vi service.yml
helm cerate tridev
helm create tridev
ls
cd tridev/
ls
cd templates/
ls
rm -rf *
vi deployhttpd.yml
cd ..
vi deployhttpd.yml
cd tridev/
ls
cd templates/
ls
vi deployhttpd.yml
vi service.yml
cd
helm list
helm install mytridev tridev
helm list
kubectl get all
kubectl get pods -o wide
helm uninstall mytridev
kubctl get all
kubectl get all
helm repo list
helm reop remove stabel
helm repo remove stabel
hel version
helm version
helm repo add prometheus-grafana-tridev https://prometheus-community.github.io/helm-charts
helm repo list
helm repo update
helm pull prometheus-grafana-tridev/kube-promtheus-stack
helm pull prometheus-grafana-tridev/kube-prometheus-stack
ls
tar -xvzf kube-prometheus-stack-78.3.0.tgz
ls
cd kube-prometheus-stack
cd templates/
ls
cd
helm install prometheus prometheus-grafana-tridev/kube-prometheus-stack
kubectl get all
kubectl edit svc prometheus-kube-prometheus-prometheus
kubectl get all
kubectl edit svc prometheus-grafana
kubectl get all
eksctl delete cluster tridev --region ap-south-1
