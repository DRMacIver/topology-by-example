---
name: Products of two proximal spaces are proximal
kind: transfer
operator: product
clauses:
- - ~arg1.proximal
  - ~arg2.proximal
  - result.proximal
status: lean
lean: TopologyByExample.ProximalSpace.prod
---
## Statement

Products of two proximal spaces are proximal.

## Proof

Run the two strategies independently using the corresponding product entourages. A point common to the balls projects to a common point in each factor, forcing convergence in both coordinates. $\blacksquare$
