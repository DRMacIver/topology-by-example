---
name: 'Fixed points on subcontinua of dendroids'
kind: general
concerns:
  properties: [continuum-space, metrizable, arc-connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.dendroid_subproperty
references:
  - {source: manka-2012-tree-like-fixed-points, locator: "Theorem 2.7, p. 117", note: "states the theorem for dendroids and attributes it to Borsuk"}
---
## Statement

Every nonempty subcontinuum of a
[dendroid](dendroid-endpoints-exist.md) has the
[fixed point property](../properties/fixed-point-property.md).
In particular, every dendroid has this property.

## Proof

A self-map of a singleton fixes its only point. Every other
subcontinuum $K$ is [itself a dendroid](dendroid-subcontinua.md).
If a continuous self-map of $K$ had no fixed point, hereditary
unicoherence would give a
[nondegenerate indecomposable subcontinuum](hereditarily-unicoherent-fixed-alternative.md)
of $K$. This subcontinuum is again a dendroid, hence arc connected.
But [no nondegenerate metrizable indecomposable continuum is path connected](indecomposable-not-path-connected.md).
$\blacksquare$
