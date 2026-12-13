---
name: Every space with finitely many open sets is Artinian
kind: implication
hypotheses:
- finitely-many-open-sets
conclusion: artinian
status: lean
lean: TopologyByExample.FiniteOpens.artinian
cross_ids:
  pi-base:
  - T000825
---
## Statement

Every space with finitely many open sets is Artinian.

## Proof

A nonempty finite collection of open sets contains a minimal member, since passing to a strictly smaller member must eventually stop. $\blacksquare$
