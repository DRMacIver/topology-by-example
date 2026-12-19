---
name: Homeomorphisms of a cocountable coarsening form a point stabiliser
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, countable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CocountableAt.stabiliserEquiv
---
## Statement

Let $X$ be uncountable, [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). As a group of permutations,
the homeomorphism group of the [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ is the stabiliser of $p$ in the homeomorphism group
of $X$, the subgroup consisting of the homeomorphisms fixing $p$.

## Proof

*Homeomorphisms of the coarsening.* The [pointed homeomorphism argument](cocountable-coarsening-pointed-homeomorphism.md)
shows that each of them fixes $p$ and is a homeomorphism in the original topology.

*Homeomorphisms fixing $p$.* In the other direction each homeomorphism of
$X$ fixing $p$ preserves the coarsened topology. These correspondences
leave the underlying permutations unchanged, so preserve composition. $\blacksquare$
