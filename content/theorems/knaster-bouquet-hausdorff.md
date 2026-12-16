---
name: 'Hausdorff separation in Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.t2, result.t2]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.instT2Space
lean_proof: "fun _ ↦ inferInstance"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a Hausdorff space is Hausdorff.

## Proof

For two base points take collars over disjoint neighbourhoods.
A sufficiently small apex ball misses a sufficiently thin base collar.
A petal point has a ball in its own petal bounded away from both ends,
which separates it from either end. Within petals use metric separation,
and distinct petals are disjoint open sets. $\blacksquare$
