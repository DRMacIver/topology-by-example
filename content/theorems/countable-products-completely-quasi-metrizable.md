---
name: Countable products of completely quasi-metrizable spaces
kind: general
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.pi
concerns:
  properties: [completely-quasi-metrizable]
---
## Statement

A countable product of [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) spaces is completely quasi-metrizable.

## Proof

Use the [capped supremum distance](countable-products-quasi-metrizable.md) with Smyth-complete distances in the factors. Every forward Cauchy sequence is coordinatewise forward Cauchy. Choose symmetric limits in the factors. At each positive tolerance only finitely many coordinates require control, so the sequence converges symmetrically to the tuple of limits. $\blacksquare$
