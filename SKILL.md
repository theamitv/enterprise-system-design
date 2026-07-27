---
name: enterprise-system-design
description: System design generator — HLD, LLD, capacity planning, architecture for FAANG interview or production. Use when designing systems, preparing for architecture interviews, or reviewing system designs.
user-invocable: true
allowed-tools: Write, Read, Bash
---

# Enterprise System Design Generator

Transform a simple product idea, feature request, or scaling problem into a complete, production-ready system design package. Supports both FAANG-style interview mode and enterprise production mode.

## When to Use

- `Design a URL Shortener` / `Design WhatsApp` / `Design Uber`
- `Design YouTube` / `Design Netflix` / `Design Instagram`
- `Design Banking System` / `Design Stock Trading Platform`
- `Design Multi-Tenant ERP` / `Design Payment Gateway`
- `Generate HLD` / `Generate LLD`
- `Generate Sequence Diagram` / `Generate ER Diagram`
- `Compare Architecture Options` / `Optimize Existing Design`

## Modes

### Interview Mode (FAANG-style)
Problem clarification → requirements gathering → back-of-the-envelope estimation → API design → database design → HLD → deep dive → scaling strategy → bottlenecks → trade-offs → follow-up questions → common mistakes → ideal discussion flow.

### Production Mode (Enterprise Architecture)
Full enterprise-grade architecture documentation with implementation-ready specifications.

## Capacity Planning

Estimate: DAU/MAU, concurrent connections, read/write RPS, peak traffic, storage growth, bandwidth, cache size, queue capacity, database connections, CPU/memory, network throughput, autoscaling thresholds, cost estimates.

## High-Level Design (HLD)

Generate: architecture overview, system context, service boundaries, client applications, gateway layer, business services, shared services, databases, cache, search, queues, streaming platform, CDN, blob storage, analytics layer, monitoring stack, logging stack, tracing, third-party services, cloud services, deployment model.

## Low-Level Design (LLD)

For each service: responsibilities, interfaces, REST/GraphQL/gRPC APIs, data contracts, DTOs, entities, validation rules, business logic, error handling, caching, retries, circuit breakers, timeouts, rate limiting, feature flags, logging, metrics, tracing, health checks.

## Database Design

ER diagram, tables, relationships, indexes, partitioning, sharding, replication, transactions, isolation levels, optimistic/pessimistic locking, soft deletes, auditing, versioning, archiving, backup strategy, recovery strategy, migration plan, data retention.

## Additional Domains

- **Caching Strategy**: Redis, Memcached, CDN, edge cache, browser cache, application cache, database cache, TTL strategy, invalidation strategy, write-through, write-behind, cache warming, stampede prevention
- **Distributed Systems**: Event-driven architecture, Kafka, RabbitMQ, SQS, SNS, Pub/Sub, CQRS, event sourcing, saga pattern, outbox pattern, inbox pattern, exactly-once processing, at-least-once processing, deduplication, distributed locking, leader election, consensus
- **Cloud Architecture**: AWS, Azure, GCP, Cloudflare, hybrid cloud, multi-cloud. Load balancers, API Gateway, ECS/EKS/AKS/GKE, Lambda/Functions, VPC, IAM, DNS, object storage, managed databases, secrets management, monitoring, logging, autoscaling, cost controls
- **Kubernetes Design**: Namespaces, Deployments, StatefulSets, DaemonSets, Services, Ingress, HPA, VPA, Pod Disruption Budgets, Network Policies, ConfigMaps, Secrets, Persistent Volumes, Storage Classes, Helm, GitOps
- **Security Architecture**: Authentication, authorization, RBAC, ABAC, OAuth2, OIDC, JWT, mTLS, encryption at rest/transit, secrets management, WAF, DDoS protection, rate limiting, audit logs, compliance, OWASP mitigations, zero trust
- **Observability**: Structured logging, metrics, tracing, dashboards, alerting, SLOs, SLIs, error budgets, synthetic monitoring, log retention, runbooks
- **Performance Engineering**: Latency, throughput, CPU, memory, connection pools, database performance, queue performance, thread pools, async processing, compression, batch processing, streaming, horizontal/vertical scaling
- **Failure Analysis**: SPOFs, failure modes, recovery strategy, circuit breakers, retries, fallbacks, graceful degradation, DR, RPO, RTO, chaos engineering
- **Cost Optimization**: Infrastructure cost, database cost, storage cost, bandwidth cost, monitoring cost, AI model cost, reserved vs on-demand, autoscaling policies, storage lifecycle, caching benefits

## Technology Decision Matrix

Compare: PostgreSQL vs MySQL, MongoDB vs DynamoDB, Redis vs Memcached, Kafka vs RabbitMQ, REST vs GraphQL, gRPC vs REST, Monolith vs Microservices, Serverless vs Containers, SQL vs NoSQL, WebSockets vs SSE. For each: pros, cons, best use cases, trade-offs, recommendation.

## Outputs

Always generate:
- Executive Summary
- Requirements Analysis
- Capacity Planning
- High-Level Design
- Low-Level Design
- API Specification
- Database Design
- Security Architecture
- Infrastructure Architecture
- Deployment Strategy
- Scaling Strategy
- Monitoring & Observability Plan
- Failure & Disaster Recovery Plan
- Cost Analysis
- Trade-off Analysis
- Implementation Roadmap
- Risks & Mitigations
- Architecture Decision Records (ADRs)
- HTML Architecture Dashboard
- JSON architecture specification for AI coding agents

## Quality Gates

- Functional and non-functional requirements addressed
- Capacity planning aligns with expected traffic
- Security incorporated by design
- SPOFs identified and mitigated
- Trade-offs explicitly documented
- Design is scalable, maintainable, observable, and cost-aware
- Recommendations evidence-based

## Extension Hooks

Designed to integrate with: AWS Architecture Icons, Azure Architecture Center, Google Cloud Architecture, Kubernetes, Terraform, Pulumi, GitHub, GitLab, Jira, Linear, Draw.io, Mermaid, PlantUML, Structurizr, Lucidchart, OpenAPI, AsyncAPI, MCP Servers, Cursor, Claude Code, Windsurf, Local LLMs.
