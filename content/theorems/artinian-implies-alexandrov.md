---
name: Every Artinian space is Alexandrov
kind: implication
hypotheses:
- artinian
conclusion: alexandrov
status: lean
lean: TopologyByExample.ArtinianSpace.alexandrov
cross_ids:
  pi-base:
  - T000826
---
## Statement

Every Artinian space is Alexandrov.

## Proof

Let $A$ be an intersection of open sets. Choose a minimal open superset $U$ of $A$, which exists since the whole space is one such superset. Intersecting $U$ with any of the original open sets leaves $U$ unchanged by minimality. Hence $U=A$. $\blacksquare$
