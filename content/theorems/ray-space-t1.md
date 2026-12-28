---
name: Ray spaces are T₁
kind: transfer
operator: ray-resolution
clauses:
  - [result.t1]
status: lean
lean: instance
---
## Statement

Every [ray space](../operators/ray-resolution.md) is
[$T_1$](../properties/t1.md).

## Proof

Fix a point $(q,s)$. At any other point $(p,t)$ use a basic
neighbourhood with bound $s$. If $p=q$, take its central interval
to avoid $s$. The neighbourhood misses $(q,s)$ in either case,
so the singleton is closed. $\blacksquare$
