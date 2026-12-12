---
name: Products of two strongly Choquet spaces are strongly Choquet
kind: transfer
operator: product
clauses:
- - ~arg1.strongly-choquet
  - ~arg2.strongly-choquet
  - result.strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.prod
---
## Statement

Products of two strongly Choquet spaces are strongly Choquet.

## Proof

Refine each marked neighbourhood to an open rectangle about the marked point. Feed its factors to the two winning strategies and reply with the product of their answers. Each coordinate play is legal. Pairing points from the two intersections gives a point in every marked rectangle. $\blacksquare$
