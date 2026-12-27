---
name: Fixed-point-free maps arbitrarily close to the apex
kind: general
concerns:
  properties: [fixed-point-property]
  spaces: [gate-space, punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.nhds_not_fixed
---
## Statement

Every neighbourhood of the apex in the
[gate space](../spaces/gate-space/index.md) admits a continuous
self-map without fixed points. The same holds after deleting the
apex from any such neighbourhood.

## Proof

Write $R$ and $s$ for the [retraction and section](gate-space-neighbourhood-retract.md)
of the product $P=[0,\infty)^{\mathbb N}$. Translation $t$ by
the constant sequence one is fixed-point-free on $P$. A fixed
point of $s t R$ would give a fixed point of $t$ on applying $R$.
$\blacksquare$
