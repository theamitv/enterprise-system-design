---
name: enterprise-system-design
description: "System design generator — HLD, LLD, capacity planning, architecture for FAANG interview or production. Use when designing systems, preparing for architecture interviews, or reviewing system designs. Triggers on: 'design a URL shortener', 'design WhatsApp', 'design Uber', 'design YouTube', 'design Netflix', 'design Instagram', 'design banking system', 'design payment gateway', 'generate HLD', 'generate LLD', 'generate sequence diagram', 'compare architecture options', 'optimize existing design'."
---

# Enterprise System Design Generator

Transform a simple product idea, feature request, or scaling problem into a complete, production-ready system design package. Supports both FAANG-style interview mode and enterprise production mode.

## Quick Start

When the user says "design [system]" or "generate HLD", do NOT jump into diagrams. First gather requirements:

1. "What's the problem statement? What does this system need to do?"
2. "What are the scale requirements? Expected users, traffic, data volume?"
3. "Any constraints? Budget, timeline, tech stack preferences?"
4. "Is this for an interview or production?"

Then run the appropriate mode.

## Core Philosophy: Decision-Driven Design

```
Traditional:  Diagram → (hope it works)
System Design:  Requirements → Capacity Planning → Trade-off Analysis → Design → ADRs
```

Every architectural decision must include:
1. **Options considered** — What alternatives were evaluated?
2. **Trade-offs** — What was gained and what was sacrificed?
3. **Recommendation** — Which option was chosen and why?

## Modes

### Interview Mode (FAANG-style)
Problem clarification → requirements gathering → back-of-the-envelope estimation → API design → database design → HLD → deep dive → scaling strategy → bottlenecks → trade-offs → follow-up questions → common mistakes → ideal discussion flow.

### Production Mode (Enterprise Architecture)
Full enterprise-grade architecture documentation with implementation-ready specifications, ADRs, and migration plans.

## Capacity Planning

Estimate: DAU/MAU, concurrent connections, read/write RPS, peak traffic, storage growth, bandwidth, cache size, queue capacity, database connections, CPU/memory, network throughput, autoscaling thresholds, cost estimates. Use `scripts/estimate.sh` for quick calculations.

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

Before finalizing, verify:
- Functional and non-functional requirements addressed
- Capacity planning aligns with expected traffic
- Security incorporated by design
- SPOFs identified and mitigated
- Trade-offs explicitly documented
- Design is scalable, maintainable, observable, and cost-aware
- Recommendations evidence-based

## Non-Negotiables

1. **Never generate only diagrams.** Every decision must be explained.
2. **Always document trade-offs.** There's no perfect design — only informed choices.
3. **Think at Google/Amazon scale.** Design for 10x growth, not current load.
4. **Security by design.** Not an afterthought — built into every layer.
5. **Cost matters.** The best architecture that nobody can afford is useless.

## Reference Files

Load on demand:

| File | When to Load | Contents |
|------|-------------|----------|
| `references/patterns.md` | During design | Common system design patterns and trade-off framework |

## Extension Hooks

Designed to integrate with: AWS Architecture Icons, Azure Architecture Center, Google Cloud Architecture, Kubernetes, Terraform, Pulumi, GitHub, GitLab, Jira, Linear, Draw.io, Mermaid, PlantUML, Structurizr, Lucidchart, OpenAPI, AsyncAPI, MCP Servers, Cursor, Claude Code, Windsurf, Local LLMs.
