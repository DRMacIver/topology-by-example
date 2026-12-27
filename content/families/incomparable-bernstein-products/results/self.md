---
name: 'Self-maps of a factor'
order: 5
status: lean
lean: TopologyByExample.BernsteinCross.classification
---
## Statement

The continuous self-maps of $G_i$ are exactly the maps
$x\mapsto qx+b$ with $q\in\mathbb Q$ and $b\in G_i$.

## Proof

*Necessity.* Apply the [affine formula](affine.md) to a self-map.

*Sufficiency.* Each such
formula preserves the rational subspace and is continuous in the
subspace topology. The ones with $q\ne 0$ are the
[homeomorphisms](../../bernstein-colors/results/classification.md). $\blacksquare$
