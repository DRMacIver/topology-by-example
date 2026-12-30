---
name: Countable decompositions of second-countable images of coloured Souslin trees
kind: general
concerns: {properties: [second-countable, projectively-sigma-compact, sigma-compact]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.countable_images
---
## Statement

Under the hypotheses of the [Souslin tree covering
theorem](souslin-colours-hereditarily-lindelof.md), every continuous
image of $X$ in a [second-countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) space is a countable union of continuous
images of $Y$.

## Proof

Apply [factorization on cones](souslin-colours-factor.md) to
the map. Each cone at the resulting level contributes exactly
one continuous image of $Y$, since every colour occurs there.
That level is countable, and every higher node extends a node
at that level. The countably many nodes below it contribute only
singletons, also continuous images of $Y$. $\blacksquare$

If $Y$ is [σ-compact](../properties/sigma-compact.md), then $X$ is
[projectively σ-compact](../properties/projectively-sigma-compact.md).
Indeed a separable metrizable space is second countable and $T_0$,
and a countable union of continuous images of a σ-compact space is
σ-compact.
