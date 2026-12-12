---
name: Every T₀ space with finitely many open sets is finite
kind: implication
hypotheses:
- finitely-many-open-sets
- t0
conclusion: finite
status: lean
lean: TopologyByExample.FiniteOpens.finite
cross_ids:
  pi-base:
  - T000823
---
## Statement

Every T₀ space with finitely many open sets is finite.

## Proof

The map sending a point to the set of all its open neighbourhoods is injective by the T₀ condition. Its codomain is the finite power set of the topology. $\blacksquare$
