---
name: 'Having a $\sigma$-locally finite base passes from an Alexandroff duplicate to its space'
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.sigmaLocallyFiniteBase_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$
[has a $\sigma$-locally finite base](../properties/sigma-locally-finite-base.md), then $X$
has a $\sigma$-locally finite base.

## Proof

Pulling back a $\sigma$-locally finite base of $D(X)$ along the topological embedding
$i : X \to D(X)$ produces a $\sigma$-locally finite base of $X$. $\blacksquare$
