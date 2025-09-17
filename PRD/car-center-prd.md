# 자동차 정비 예약 시스템 PRD (Product Requirements Document)

**문서 버전**: 1.0  
**작성일**: 2024-12-19  
**작성자**: CarCare Development Team  
**상태**: 초안  

## 📋 문서 개요

### 문서 목적
본 문서는 자동차 정비 예약 시스템의 제품 요구사항을 정의하고, 개발팀이 체계적으로 시스템을 구현할 수 있도록 가이드라인을 제공합니다.

### 적용 규칙
- **코딩 컨벤션**: 004-code-style-conventions.mdc 준수
- **API 설계**: 002-restful-api-guidelines.mdc + 008-swagger-api-documentation.mdc 적용
- **데이터베이스**: 003-mybatis-database-guidelines.mdc + 006-database-development-rules.mdc 적용
- **프로젝트 설정**: 001-spring-boot-project-setup.mdc 확인

---

## 🎯 1. 비즈니스 목표 및 성공 지표

### 1.1 비즈니스 목표
- **주요 목표**: 자동차 정비 예약 프로세스의 디지털화를 통한 고객 편의성 향상
- **부목표**: 
  - 정비소 운영 효율성 증대
  - 투명한 정비 프로세스 제공
  - 고객-정비소 간 신뢰 관계 구축

### 1.2 핵심 성공 지표 (KPI)
- **사용자 참여도**: 월 활성 사용자 10,000명 달성 (6개월 내)
- **예약 전환율**: 사이트 방문자 대비 예약 완료율 15% 이상
- **고객 만족도**: 평균 별점 4.2/5.0 이상 유지
- **정비소 등록률**: 지역별 주요 정비소 80% 이상 등록
- **수익성**: 플랫폼 수수료를 통한 월 매출 1억원 달성 (1년 내)

### 1.3 시장 분석
- **타겟 시장**: 국내 자동차 보유 가구 (약 1,500만 가구)
- **시장 규모**: 연간 자동차 정비 시장 15조원
- **경쟁사 분석**: 기존 오프라인 중심 → 온라인 플랫폼 전환 필요성
- **시장 기회**: 디지털 네이티브 세대의 온라인 서비스 선호도 증가

---

## 👥 2. 사용자 정의 및 페르소나

### 2.1 주요 사용자 그룹

#### 2.1.1 일반 고객 (Primary User)
- **프로필**: 25-55세, 자동차 보유자
- **특성**: 편리함과 투명성을 중시, 모바일 친화적
- **니즈**: 
  - 간편한 예약 프로세스
  - 투명한 가격 정보
  - 실시간 진행상황 확인
  - 신뢰할 수 있는 정비소 정보

#### 2.1.2 정비소 사업자 (Business User)
- **프로필**: 정비소 운영자, 정비사
- **특성**: 효율적인 운영 도구 필요, 고객 관리 중시
- **니즈**:
  - 예약 관리 시스템
  - 고객 커뮤니케이션 도구
  - 수익 분석 대시보드
  - 온라인 마케팅 채널

#### 2.1.3 시스템 관리자 (Admin User)
- **프로필**: 플랫폼 운영진
- **특성**: 전체 시스템 모니터링 및 관리
- **니즈**:
  - 플랫폼 전체 현황 모니터링
  - 사용자/정비소 관리
  - 정산 및 수수료 관리

### 2.2 사용자 페르소나

#### 페르소나 A: "바쁜 직장인 김모씨"
- **나이**: 35세, 남성
- **직업**: 회사원
- **차량**: 2019년식 쏘나타
- **페인 포인트**: 
  - 정비소 방문 시간 부족
  - 정비 비용 불투명성
  - 진행상황 확인 어려움
- **목표**: 빠르고 투명한 정비 서비스

#### 페르소나 B: "꼼꼼한 차량 관리자 이모씨"
- **나이**: 45세, 여성
- **직업**: 자영업
- **차량**: 2020년식 그랜져
- **페인 포인트**:
  - 정비 이력 관리 어려움
  - 정기점검 일정 놓침
  - 신뢰할 수 있는 정비소 찾기 어려움
- **목표**: 체계적인 차량 관리

---

## 🚀 3. 핵심 기능 및 사용자 스토리

### 3.1 핵심 기능 우선순위

#### Phase 1: MVP (최소 기능 제품)
1. **사용자 인증 시스템**
2. **기본 예약 시스템**
3. **정비소 정보 관리**
4. **기본 결제 시스템**
5. **알림 시스템**

#### Phase 2: 확장 기능
1. **고급 예약 관리**
2. **실시간 진행상황 추적**
3. **리뷰 및 평점 시스템**
4. **정비 이력 관리**

#### Phase 3: 고도화 기능
1. **AI 기반 추천 시스템**
2. **고급 분석 도구**
3. **모바일 앱**
4. **외부 API 연동**

### 3.2 상세 사용자 스토리

#### 3.2.1 사용자 인증 및 관리
```
As a 고객
I want to 소셜 로그인으로 간편하게 가입하고
So that 복잡한 회원가입 과정 없이 서비스를 이용할 수 있다

Acceptance Criteria:
- 구글, 네이버, 카카오 소셜 로그인 지원
- 휴대폰 번호 인증 (SMS)
- 이용약관 및 개인정보처리방침 동의 필수
- 사업자 회원 별도 가입 프로세스
```

#### 3.2.2 예약 시스템
```
As a 고객
I want to 내 위치 근처의 정비소를 검색하고
So that 편리한 위치의 정비소에서 정비를 받을 수 있다

Acceptance Criteria:
- 지도 기반 정비소 검색
- 거리순/평점순/가격순 정렬 옵션
- 정비소 상세 정보 (운영시간, 서비스, 리뷰)
- 실시간 예약 가능 시간 확인
```

#### 3.2.3 정비 프로세스 관리
```
As a 고객
I want to 정비 진행상황을 실시간으로 확인하고
So that 언제 차량을 찾으러 가야 할지 알 수 있다

Acceptance Criteria:
- 6단계 정비 프로세스 시각화
- 각 단계별 예상 완료 시간
- 정비사 코멘트 및 사진
- 완료 시 즉시 알림
```

#### 3.2.4 결제 시스템
```
As a 고객
I want to 다양한 결제 수단으로 안전하게 결제하고
So that 편리하고 신뢰할 수 있는 방식으로 비용을 지불할 수 있다

Acceptance Criteria:
- 신용카드, 계좌이체, 간편결제 지원
- 사전결제/후결제 옵션
- 할인 쿠폰 자동 적용
- 영수증 자동 발송
```

---

## 🏗️ 4. 기술 아키텍처 및 제약사항

### 4.1 기술 스택

#### 4.1.1 백엔드
- **프레임워크**: Spring Boot 3.x
- **언어**: Java 17+
- **데이터베이스**: 
  - Primary: PostgreSQL (운영)
  - Secondary: H2 (개발/테스트)
- **ORM**: MyBatis
- **보안**: Spring Security + JWT
- **문서화**: Swagger/OpenAPI 3.0

#### 4.1.2 프론트엔드 (향후 확장)
- **프레임워크**: React 18+ 또는 Vue.js 3+
- **상태관리**: Redux/Vuex
- **UI 라이브러리**: Material-UI/Vuetify
- **지도 API**: 카카오맵 API

#### 4.1.3 인프라
- **클라우드**: AWS/Azure/GCP
- **컨테이너**: Docker + Kubernetes
- **CI/CD**: GitHub Actions
- **모니터링**: Prometheus + Grafana

### 4.2 아키텍처 패턴

#### 4.2.1 도메인 기반 패키지 구조
```
com.carcare.domain
├── user/
│   ├── controller/     # 사용자 관련 API
│   ├── service/        # 비즈니스 로직
│   ├── repository/     # 데이터 접근
│   ├── dto/           # 데이터 전송 객체
│   ├── config/        # 설정
│   └── exception/     # 예외 처리
├── car/               # 차량 관리
├── reservation/       # 예약 시스템  
├── payment/          # 결제 시스템
├── notification/     # 알림 시스템
└── review/           # 리뷰 시스템
```

#### 4.2.2 API 설계 원칙
- RESTful API 설계 원칙 준수
- HTTP 상태코드 적절한 사용
- 일관된 API 응답 구조
- Swagger 문서화 필수

### 4.3 제약사항 및 고려사항

#### 4.3.1 성능 요구사항
- **응답시간**: 웹페이지 로딩 3초 이내
- **동시접속**: 100명 이상 지원
- **시스템 가용성**: 99.5% 이상
- **데이터베이스**: 응답시간 1.5초 이내

#### 4.3.2 보안 요구사항
- SSL/TLS 암호화 통신 필수
- 개인정보 암호화 저장
- RBAC 기반 접근 제어
- SQL 인젝션 방어
- OWASP Top 10 보안 취약점 대응

#### 4.3.3 확장성 고려사항
- 마이크로서비스 아키텍처 고려
- API 기반 모듈화
- 수평적 확장 가능한 설계
- 캐싱 전략 적용

---

## 📊 5. 데이터 모델 및 API 명세

### 5.1 핵심 데이터 모델

#### 5.1.1 사용자 (Users)
```sql
-- 사용자 기본 정보
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_uuid VARCHAR(36) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(20) DEFAULT 'CUSTOMER',
    is_active BOOLEAN DEFAULT true,
    email_verified BOOLEAN DEFAULT false,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### 5.1.2 차량 (Vehicles)
```sql
-- 차량 정보
CREATE TABLE vehicles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    vehicle_uuid VARCHAR(36) UNIQUE NOT NULL,
    user_id BIGINT NOT NULL,
    make VARCHAR(100) NOT NULL,           -- 제조사
    model VARCHAR(100) NOT NULL,          -- 모델명
    year INTEGER NOT NULL,                -- 연식
    license_plate VARCHAR(20) UNIQUE NOT NULL,
    vin VARCHAR(17),                      -- 차대번호
    engine_type VARCHAR(50),              -- 엔진 타입
    fuel_type VARCHAR(20),                -- 연료 타입
    mileage INTEGER DEFAULT 0,            -- 주행거리
    color VARCHAR(50),                    -- 차량 색상
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### 5.1.3 정비소 (Service Centers)
```sql
-- 정비소 정보
CREATE TABLE service_centers (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    center_uuid VARCHAR(36) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,                     -- 정비소 소개
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255),
    business_hours JSONB,                 -- 운영시간 (JSON 형태)
    rating NUMERIC(3,2) DEFAULT 0.0,
    total_reviews INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    owner_id BIGINT,                      -- 정비소 소유자
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(id)
);
```

#### 5.1.4 서비스 타입 (Service Types)
```sql
-- 정비 서비스 종류
CREATE TABLE service_types (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(50) NOT NULL,        -- 카테고리 (엔진, 브레이크, 타이어 등)
    estimated_duration INTEGER,           -- 예상 소요시간(분)
    base_price NUMERIC(10,2),            -- 기본 가격
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### 5.1.5 예약 (Reservations)
```sql
-- 예약 정보
CREATE TABLE reservations (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    reservation_uuid VARCHAR(36) UNIQUE NOT NULL,
    user_id BIGINT NOT NULL,
    vehicle_id BIGINT NOT NULL,
    service_center_id BIGINT NOT NULL,
    service_type_id BIGINT NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',     -- PENDING, CONFIRMED, IN_PROGRESS, COMPLETED, CANCELLED
    scheduled_date TIMESTAMP NOT NULL,        -- 예약 일시
    estimated_duration INTEGER,              -- 예상 소요시간(분)
    customer_notes TEXT,                     -- 고객 요청사항
    mechanic_notes TEXT,                     -- 정비사 메모
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
    FOREIGN KEY (service_center_id) REFERENCES service_centers(id),
    FOREIGN KEY (service_type_id) REFERENCES service_types(id)
);
```

#### 5.1.6 견적서 (Quotes)
```sql
-- 견적서 정보
CREATE TABLE quotes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    quote_uuid VARCHAR(36) UNIQUE NOT NULL,
    reservation_id BIGINT NOT NULL,
    labor_cost NUMERIC(10,2) DEFAULT 0.00,   -- 공임비
    parts_cost NUMERIC(10,2) DEFAULT 0.00,   -- 부품비
    tax_amount NUMERIC(10,2) DEFAULT 0.00,   -- 세금
    total_amount NUMERIC(10,2) DEFAULT 0.00, -- 총액
    status VARCHAR(20) DEFAULT 'DRAFT',       -- DRAFT, SENT, APPROVED, REJECTED
    valid_until TIMESTAMP,                   -- 견적 유효기간
    notes TEXT,                              -- 견적 관련 메모
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id)
);
```

#### 5.1.7 견적 항목 (Quote Items)
```sql
-- 견적서 상세 항목
CREATE TABLE quote_items (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    quote_id BIGINT NOT NULL,
    item_type VARCHAR(20) NOT NULL,          -- LABOR, PART
    description TEXT NOT NULL,               -- 항목 설명
    quantity INTEGER DEFAULT 1,             -- 수량
    unit_price NUMERIC(10,2) NOT NULL,      -- 단가
    total_price NUMERIC(10,2) NOT NULL,     -- 총액
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quote_id) REFERENCES quotes(id)
);
```

#### 5.1.8 결제 (Payments)
```sql
-- 결제 정보
CREATE TABLE payments (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    payment_uuid VARCHAR(36) UNIQUE NOT NULL,
    reservation_id BIGINT NOT NULL,
    quote_id BIGINT,
    amount NUMERIC(10,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,     -- CARD, BANK_TRANSFER, MOBILE, etc.
    status VARCHAR(20) DEFAULT 'PENDING',    -- PENDING, COMPLETED, FAILED, REFUNDED
    transaction_id VARCHAR(255),            -- 외부 결제 시스템 거래 ID
    payment_gateway VARCHAR(50),            -- 결제 게이트웨이
    receipt_url VARCHAR(500),               -- 영수증 URL
    paid_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id),
    FOREIGN KEY (quote_id) REFERENCES quotes(id)
);
```

#### 5.1.9 리뷰 (Reviews)
```sql
-- 리뷰 정보
CREATE TABLE reviews (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    review_uuid VARCHAR(36) UNIQUE NOT NULL,
    reservation_id BIGINT NOT NULL,
    rating INTEGER NOT NULL,                 -- 1-5점 평점
    comment TEXT,                           -- 리뷰 내용
    review_images TEXT,                     -- 이미지 URL (JSON Array)
    is_visible BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id)
);
```

#### 5.1.10 리뷰 답글 (Review Replies)
```sql
-- 리뷰 답글 (정비소 응답)
CREATE TABLE review_replies (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    review_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,              -- 답글 작성자 (정비소 소유자)
    content TEXT NOT NULL,                  -- 답글 내용
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (review_id) REFERENCES reviews(id),
    FOREIGN KEY (author_id) REFERENCES users(id)
);
```

#### 5.1.11 알림 (Notifications)
```sql
-- 알림 정보
CREATE TABLE notifications (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    notification_uuid VARCHAR(36) UNIQUE NOT NULL,
    user_id BIGINT NOT NULL,
    type VARCHAR(50) NOT NULL,              -- 알림 타입
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT false,
    related_entity_type VARCHAR(50),        -- 연관 엔티티 타입
    related_entity_id BIGINT,              -- 연관 엔티티 ID
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### 5.1.12 알림 설정 (Notification Settings)
```sql
-- 사용자별 알림 설정
CREATE TABLE notification_settings (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    sms_enabled BOOLEAN DEFAULT true,
    push_enabled BOOLEAN DEFAULT true,
    email_enabled BOOLEAN DEFAULT true,
    in_app_enabled BOOLEAN DEFAULT true,
    night_mode_enabled BOOLEAN DEFAULT false,
    quiet_start_hour INTEGER DEFAULT 22,    -- 알림 금지 시작 시간
    quiet_end_hour INTEGER DEFAULT 8,       -- 알림 금지 종료 시간
    promotion_enabled BOOLEAN DEFAULT true, -- 프로모션 알림 허용
    timezone VARCHAR(50) DEFAULT 'Asia/Seoul',
    language VARCHAR(10) DEFAULT 'ko',
    type_settings JSONB DEFAULT '{}',       -- 알림 타입별 세부 설정
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

### 5.2 핵심 API 명세

#### 5.2.1 사용자 인증 API
```yaml
# 회원가입
POST /api/v1/auth/register
Content-Type: application/json

Request:
{
  "email": "user@example.com",
  "password": "password123",
  "name": "홍길동",
  "phone": "010-1234-5678",
  "role": "CUSTOMER"
}

Response: 201 Created
{
  "success": true,
  "data": {
    "userUuid": "550e8400-e29b-41d4-a716-446655440000",
    "email": "user@example.com",
    "name": "홍길동",
    "role": "CUSTOMER",
    "isActive": true,
    "emailVerified": false
  },
  "message": "회원가입이 완료되었습니다."
}

# 로그인
POST /api/v1/auth/login
Content-Type: application/json

Request:
{
  "email": "user@example.com",
  "password": "password123"
}

Response: 200 OK
{
  "success": true,
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refreshToken": "dGhpcyBpcyBhIHJlZnJlc2ggdG9rZW4...",
    "user": {
      "userUuid": "550e8400-e29b-41d4-a716-446655440000",
      "email": "user@example.com",
      "name": "홍길동",
      "role": "CUSTOMER"
    }
  },
  "message": "로그인이 완료되었습니다."
}
```

#### 5.2.2 차량 관리 API
```yaml
# 차량 등록
POST /api/v1/vehicles
Authorization: Bearer {jwt_token}
Content-Type: application/json

Request:
{
  "make": "현대",
  "model": "쏘나타",
  "year": 2019,
  "licensePlate": "123가4567",
  "vin": "KMHL14JA0KA000000",
  "engineType": "2.0 GDI",
  "fuelType": "GASOLINE",
  "mileage": 35000,
  "color": "흰색"
}

Response: 201 Created
{
  "success": true,
  "data": {
    "vehicleUuid": "550e8400-e29b-41d4-a716-446655440001",
    "make": "현대",
    "model": "쏘나타",
    "year": 2019,
    "licensePlate": "123가4567",
    "mileage": 35000
  },
  "message": "차량이 등록되었습니다."
}
```

#### 5.2.3 정비소 검색 API
```yaml
# 정비소 검색
GET /api/v1/service-centers/search?city=서울&state=강남구&sort=rating
Authorization: Bearer {jwt_token}

Response: 200 OK
{
  "success": true,
  "data": {
    "serviceCenters": [
      {
        "centerUuid": "550e8400-e29b-41d4-a716-446655440002",
        "name": "ABC 자동차 정비소",
        "description": "20년 경력의 전문 정비소",
        "address": "서울시 강남구 테헤란로 123",
        "city": "서울",
        "state": "강남구",
        "phone": "02-1234-5678",
        "rating": 4.5,
        "totalReviews": 123,
        "isActive": true,
        "businessHours": {
          "monday": "09:00-18:00",
          "tuesday": "09:00-18:00",
          "wednesday": "09:00-18:00",
          "thursday": "09:00-18:00",
          "friday": "09:00-18:00",
          "saturday": "09:00-15:00",
          "sunday": "휴무"
        }
      }
    ],
    "totalCount": 15,
    "pagination": {
      "page": 1,
      "size": 10,
      "totalPages": 2
    }
  }
}
```

#### 5.2.4 예약 관리 API
```yaml
# 예약 생성
POST /api/v1/reservations
Authorization: Bearer {jwt_token}
Content-Type: application/json

Request:
{
  "vehicleUuid": "550e8400-e29b-41d4-a716-446655440001",
  "serviceCenterUuid": "550e8400-e29b-41d4-a716-446655440002",
  "serviceTypeId": 1,
  "scheduledDate": "2024-12-25T14:00:00",
  "customerNotes": "엔진에서 이상한 소리가 납니다. 점검 부탁드립니다."
}

Response: 201 Created
{
  "success": true,
  "data": {
    "reservationUuid": "550e8400-e29b-41d4-a716-446655440003",
    "status": "PENDING",
    "scheduledDate": "2024-12-25T14:00:00",
    "estimatedDuration": 60,
    "serviceCenter": {
      "name": "ABC 자동차 정비소",
      "phone": "02-1234-5678"
    },
    "serviceType": {
      "name": "엔진오일 교체",
      "category": "엔진 관련",
      "basePrice": 80000
    }
  },
  "message": "예약이 성공적으로 생성되었습니다."
}

# 예약 목록 조회
GET /api/v1/reservations?status=PENDING&page=1&size=10
Authorization: Bearer {jwt_token}

Response: 200 OK
{
  "success": true,
  "data": {
    "reservations": [
      {
        "reservationUuid": "550e8400-e29b-41d4-a716-446655440003",
        "status": "PENDING",
        "scheduledDate": "2024-12-25T14:00:00",
        "vehicle": {
          "make": "현대",
          "model": "쏘나타",
          "licensePlate": "123가4567"
        },
        "serviceCenter": {
          "name": "ABC 자동차 정비소"
        },
        "serviceType": {
          "name": "엔진오일 교체"
        },
        "createdAt": "2024-12-19T10:00:00"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 10,
      "totalCount": 5,
      "totalPages": 1
    }
  }
}
```

#### 5.2.5 견적서 API
```yaml
# 견적서 생성
POST /api/v1/quotes
Authorization: Bearer {jwt_token}
Content-Type: application/json

Request:
{
  "reservationUuid": "550e8400-e29b-41d4-a716-446655440003",
  "laborCost": 50000,
  "partsCost": 30000,
  "taxAmount": 8000,
  "totalAmount": 88000,
  "validUntil": "2024-12-30T23:59:59",
  "notes": "고급 엔진오일 사용",
  "items": [
    {
      "itemType": "LABOR",
      "description": "엔진오일 교체 공임비",
      "quantity": 1,
      "unitPrice": 50000,
      "totalPrice": 50000
    },
    {
      "itemType": "PART",
      "description": "엔진오일 5W-30 (4L)",
      "quantity": 1,
      "unitPrice": 30000,
      "totalPrice": 30000
    }
  ]
}

Response: 201 Created
{
  "success": true,
  "data": {
    "quoteUuid": "550e8400-e29b-41d4-a716-446655440004",
    "status": "DRAFT",
    "laborCost": 50000,
    "partsCost": 30000,
    "taxAmount": 8000,
    "totalAmount": 88000,
    "validUntil": "2024-12-30T23:59:59"
  },
  "message": "견적서가 생성되었습니다."
}
```

#### 5.2.6 결제 API
```yaml
# 결제 요청
POST /api/v1/payments
Authorization: Bearer {jwt_token}
Content-Type: application/json

Request:
{
  "reservationUuid": "550e8400-e29b-41d4-a716-446655440003",
  "quoteUuid": "550e8400-e29b-41d4-a716-446655440004",
  "amount": 88000,
  "paymentMethod": "CARD",
  "paymentGateway": "TOSS_PAYMENTS"
}

Response: 201 Created
{
  "success": true,
  "data": {
    "paymentUuid": "550e8400-e29b-41d4-a716-446655440005",
    "status": "PENDING",
    "amount": 88000,
    "paymentMethod": "CARD",
    "paymentUrl": "https://pay.toss.im/web/checkout/550e8400..."
  },
  "message": "결제가 요청되었습니다."
}
```

#### 5.2.7 리뷰 API
```yaml
# 리뷰 작성
POST /api/v1/reviews
Authorization: Bearer {jwt_token}
Content-Type: application/json

Request:
{
  "reservationUuid": "550e8400-e29b-41d4-a716-446655440003",
  "rating": 5,
  "comment": "친절하고 꼼꼼한 서비스 감사합니다.",
  "reviewImages": [
    "https://images.carcare.com/review/image1.jpg",
    "https://images.carcare.com/review/image2.jpg"
  ]
}

Response: 201 Created
{
  "success": true,
  "data": {
    "reviewUuid": "550e8400-e29b-41d4-a716-446655440006",
    "rating": 5,
    "comment": "친절하고 꼼꼼한 서비스 감사합니다.",
    "isVisible": true
  },
  "message": "리뷰가 등록되었습니다."
}
```

---

## 🔄 6. 개발 프로세스 및 일정

### 6.1 개발 방법론
- **애자일 스크럼** 방법론 적용
- **2주 스프린트** 단위 개발
- **Test-Driven Development (TDD)** 적용
- **Code Review** 필수

### 6.2 개발 단계별 일정

#### Phase 1: MVP 개발 (8주)
- **Week 1-2**: 프로젝트 설정 및 기본 인프라 구축
- **Week 3-4**: 사용자 인증 및 기본 API 개발
- **Week 5-6**: 예약 시스템 핵심 기능 개발
- **Week 7-8**: 결제 시스템 및 알림 기능 개발

#### Phase 2: 확장 기능 (6주)
- **Week 9-10**: 실시간 진행상황 추적 시스템
- **Week 11-12**: 리뷰 및 평점 시스템
- **Week 13-14**: 정비 이력 관리 시스템

#### Phase 3: 고도화 (4주)
- **Week 15-16**: AI 기반 추천 시스템
- **Week 17-18**: 성능 최적화 및 보안 강화

### 6.3 품질 관리 기준
- **단위 테스트**: 80% 이상 코드 커버리지
- **통합 테스트**: 주요 API 플로우 100% 커버
- **성능 테스트**: 응답시간 SLA 준수 확인
- **보안 테스트**: OWASP 기준 취약점 검사

---

## 📈 7. 성공 측정 및 모니터링

### 7.1 핵심 지표 (KPI)

#### 7.1.1 비즈니스 지표
- **사용자 증가율**: 월 신규 가입자 수
- **예약 전환율**: 방문자 대비 예약 완료율
- **고객 만족도**: 평균 별점 및 리뷰 점수
- **수익성**: 월 거래액 및 수수료 수익

#### 7.1.2 기술적 지표
- **시스템 성능**: 응답시간, 처리량, 에러율
- **가용성**: 시스템 업타임
- **사용자 경험**: 페이지 로딩 시간, 이탈률
- **보안**: 보안 사고 발생 건수

### 7.2 모니터링 도구
- **APM**: Application Performance Monitoring
- **로그 분석**: ELK Stack (Elasticsearch, Logstash, Kibana)
- **메트릭 수집**: Prometheus + Grafana
- **알림 시스템**: Slack/Email 기반 알림

### 7.3 A/B 테스트 계획
- **예약 플로우**: 단계 수 최적화
- **가격 표시**: 할인 표시 방식
- **알림 타이밍**: 최적 알림 시점
- **UI/UX**: 버튼 위치 및 색상

---

## ⚠️ 8. 위험 요소 및 대응 방안

### 8.1 기술적 위험
- **위험**: 대용량 트래픽 처리 실패
- **대응**: 캐싱 전략, CDN 적용, 오토스케일링
- **위험**: 데이터베이스 성능 저하
- **대응**: 쿼리 최적화, 인덱싱, 읽기 전용 복제본

### 8.2 비즈니스 위험
- **위험**: 정비소 참여율 저조
- **대응**: 초기 인센티브 제공, 마케팅 강화
- **위험**: 경쟁사 진입
- **대응**: 차별화된 서비스, 고객 락인 전략

### 8.3 보안 위험
- **위험**: 개인정보 유출
- **대응**: 암호화 강화, 접근 제어, 정기 보안 감사
- **위험**: 결제 보안 사고
- **대응**: PCI DSS 준수, 외부 결제 게이트웨이 활용

---

## 📚 9. 참고 자료 및 부록

### 9.1 관련 문서
- [요구사항 정의서](../REQ/car_center_requirements.md)
- [Cursor Project Rules](../.cursor/rules/000-cursor-project-rules.mdc)
- [Spring Boot 프로젝트 설정 가이드](../.cursor/rules/001-spring-boot-project-setup.mdc)
- [RESTful API 가이드라인](../.cursor/rules/002-restful-api-guidelines.mdc)

### 9.2 외부 API 연동
- **지도 서비스**: 카카오맵 API
- **SMS 발송**: 네이버 클라우드 플랫폼
- **결제 게이트웨이**: 토스페이먼츠, 네이버페이
- **차량 정보**: 자동차365 API

### 9.3 규정 및 법적 고려사항
- **개인정보보호법** 준수
- **전자상거래법** 준수  
- **자동차관리법** 관련 규정
- **소비자보호법** 준수

---

## ✅ 10. 승인 및 버전 관리

### 10.1 문서 승인
- **작성자**: CarCare Development Team
- **검토자**: Product Owner
- **승인자**: CTO
- **승인일**: 2024-12-19

### 10.2 변경 이력
| 버전 | 날짜 | 변경사항 | 작성자 |
|------|------|----------|--------|
| 1.0 | 2024-12-19 | 초기 문서 작성 | Development Team |

### 10.3 다음 단계
1. **기술 검토**: 아키텍처 팀 검토 완료
2. **비즈니스 검토**: 제품 팀 검토 완료  
3. **개발 착수**: 2024-12-20 예정
4. **MVP 출시**: 2025-02-15 목표

---

**문서 끝** 