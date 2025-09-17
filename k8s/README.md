# Car Center - Azure AKS 배포 가이드

이 문서는 Car Center 애플리케이션을 Azure AKS(Azure Kubernetes Service)에 배포하는 방법을 설명합니다.

## 📋 사전 요구사항

### 1. 필수 도구
- Azure CLI (최신 버전)
- kubectl CLI
- Docker
- Helm (선택사항)

### 2. Azure 리소스
- Azure Container Registry (ACR)
- Azure Kubernetes Service (AKS)
- Azure Database for PostgreSQL
- Azure Redis Cache (선택사항)

## 🚀 배포 순서

### 1. 컨테이너 이미지 빌드 및 푸시

```bash
# 1. Azure Container Registry 로그인
az acr login --name carcenterprod

# 2. Docker 이미지 빌드
docker build -t carcenterprod.azurecr.io/car-center:latest .

# 3. 이미지 푸시
docker push carcenterprod.azurecr.io/car-center:latest
```

### 2. AKS 클러스터 접근 설정

```bash
# AKS 클러스터 자격 증명 가져오기
az aks get-credentials --resource-group rg-carcare-prod --name aks-carcare-prod

# 클러스터 연결 확인
kubectl get nodes
```

### 3. Secret 생성

⚠️ **중요**: `secrets-example.yaml` 파일은 예제이므로 실제 배포시에는 사용하지 마세요.

```bash
# 데이터베이스 및 애플리케이션 시크릿 생성 (외부 서비스 비활성화로 최소화)
kubectl create secret generic car-center-secrets \
  --from-literal=DB_PASSWORD='SKax2025!' \
  --from-literal=JWT_SECRET='your-jwt-secret-base64' \
  --namespace=default

# 참고: Redis, Mail, Toss Payments, NCP SMS는 비활성화되어 있어 시크릿 불필요

# ACR 접근을 위한 이미지 풀 시크릿 생성
kubectl create secret docker-registry acr-secret \
  --docker-server=carcenterprod.azurecr.io \
  --docker-username=your-acr-username \
  --docker-password=your-acr-password \
  --docker-email=your-email@domain.com \
  --namespace=default

# 또는 Azure CLI를 사용하여 ACR 연결
az aks update -n aks-carcare-prod -g rg-carcare-prod --attach-acr carcenterprod
```

### 4. 리소스 배포

```bash
# 1. ConfigMap 적용
kubectl apply -f configmap.yaml

# 2. Deployment 적용
kubectl apply -f deployment.yaml

# 3. Service 적용
kubectl apply -f service.yaml

# 4. HPA 적용 (선택사항)
kubectl apply -f hpa.yaml

# 5. Ingress 적용 (NGINX Ingress Controller 필요)
kubectl apply -f ingress.yaml
```

### 5. 배포 상태 확인

```bash
# Pod 상태 확인
kubectl get pods -l app=car-center

# Service 상태 확인
kubectl get svc -l app=car-center

# Ingress 상태 확인
kubectl get ingress

# 로그 확인
kubectl logs -l app=car-center -f

# 애플리케이션 헬스체크
kubectl get pods -l app=car-center -o jsonpath='{.items[*].status.containerStatuses[*].ready}'
```

## 📁 파일 설명

### 핵심 배포 파일
- **`configmap.yaml`**: 애플리케이션 설정 및 환경변수
- **`deployment.yaml`**: 애플리케이션 배포 설정 (Pod, 컨테이너 스펙)
- **`service.yaml`**: 서비스 노출 설정 (LoadBalancer, ClusterIP)

### 보안 및 확장성
- **`secrets-example.yaml`**: 보안 설정 예제 (실제 사용 금지)
- **`hpa.yaml`**: 수평 확장 설정 (HPA, PDB, VPA)
- **`ingress.yaml`**: HTTPS 종료 및 라우팅 설정

## 🔧 주요 설정 사항

### 1. 리소스 할당
- **CPU 요청**: 500m (0.5 CPU)
- **CPU 제한**: 1000m (1 CPU)
- **메모리 요청**: 1Gi
- **메모리 제한**: 2Gi

### 2. 자동 확장
- **최소 Replica**: 3개
- **최대 Replica**: 10개
- **CPU 임계값**: 70%
- **메모리 임계값**: 80%

### 3. 외부 서비스 상태 (운영환경 최적화)
- **Redis**: 비활성화 ❌
- **이메일**: 비활성화 ❌
- **토스페이먼츠**: 비활성화 ❌
- **NCP SMS**: 비활성화 ❌
- **PostgreSQL**: 활성화 ✅

  ### 4. 헬스체크
- **Readiness Probe**: `/actuator/health/readiness`
- **Liveness Probe**: `/actuator/health/liveness`
- **Startup Probe**: `/actuator/health`

  ### 5. 보안 설정
- **Non-root 사용자**: UID 1000
- **읽기 전용 루트 파일시스템**: 활성화
- **권한 상승 방지**: 활성화
- **보안 헤더**: HTTPS, HSTS, CSP 등

## 🌐 도메인 및 네트워킹

### 외부 접근 도메인
- **API**: `https://api.carcare.com`
- **메인**: `https://carcare.com`
- **WWW**: `https://www.carcare.com`

### 내부 관리 도메인
- **관리자**: `https://admin.carcare.com`
- **모니터링**: `/actuator` 경로

### 인증서
- **Let's Encrypt**: 자동 SSL 인증서 갱신
- **Cert-manager**: 인증서 관리 자동화

## 🔍 모니터링 및 로깅

### 메트릭 엔드포인트
- **Prometheus**: `/actuator/prometheus`
- **헬스체크**: `/actuator/health`
- **정보**: `/actuator/info`

### 로그 수집
- **로그 위치**: `/app/logs/car-center-prod.log`
- **로그 로테이션**: 200MB, 60일 보관

## 🛠️ 트러블슈팅

### 일반적인 문제

1. **Pod가 시작되지 않음**
   ```bash
   kubectl describe pod <pod-name>
   kubectl logs <pod-name>
   ```

2. **이미지 풀 에러**
   ```bash
   kubectl get secret acr-secret -o yaml
   az acr repository list --name carcenterprod
   ```

3. **ConfigMap/Secret 확인**
   ```bash
   kubectl get configmap car-center-config -o yaml
   kubectl get secret car-center-secrets -o yaml
   ```

4. **Service 연결 문제**
   ```bash
   kubectl get endpoints
   kubectl port-forward svc/car-center-service 8080:80
   ```

### 유용한 디버깅 명령어

```bash
# 모든 리소스 상태 확인
kubectl get all -l app=car-center

# 이벤트 확인
kubectl get events --sort-by=.metadata.creationTimestamp

# 노드 리소스 사용량 확인
kubectl top nodes
kubectl top pods

# Pod 내부 접근
kubectl exec -it <pod-name> -- /bin/bash
```

## 📝 업데이트 및 롤백

### 애플리케이션 업데이트
```bash
# 새 이미지로 업데이트
kubectl set image deployment/car-center-app car-center=carcenterprod.azurecr.io/car-center:v1.1.0

# 롤아웃 상태 확인
kubectl rollout status deployment/car-center-app

# 롤백
kubectl rollout undo deployment/car-center-app
```

### ConfigMap 업데이트
```bash
# ConfigMap 수정 후 적용
kubectl apply -f configmap.yaml

# Pod 재시작으로 설정 반영
kubectl rollout restart deployment/car-center-app
```

## 📞 문의 및 지원

배포 과정에서 문제가 발생할 경우:
1. 로그를 확인하고 오류 메시지를 기록
2. `kubectl describe` 명령어로 상세 정보 수집
3. 네트워크 및 보안 그룹 설정 확인
4. Azure Portal에서 AKS 클러스터 상태 점검

---

> **참고**: 이 가이드는 운영 환경을 기준으로 작성되었습니다. 보안 설정과 리소스 할당은 실제 요구사항에 맞게 조정하시기 바랍니다. 