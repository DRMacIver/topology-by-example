---
name: Lindelöfness of σ-discrete W-group subspaces with intersecting large closed sets
kind: general
concerns: {properties: [lindelof, sigma-discrete, embeds-in-w-group]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.lindelof
---
## Statement

Let $X$ be a [σ-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space in which any two uncountable
closed sets intersect. If $X$ [embeds in a $W$-group](../properties/embeds-in-w-group.md)
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

Suppose $X$ were not Lindelöf. Then $X$ is uncountable. If some
point $x$ had no countable neighbourhood, each open neighbourhood
of $x$ would contain an uncountable closed neighbourhood, by
regularity. The complement of the open neighbourhood would then
be countable, making every open cover reducible to a countable
one.

Thus $X$ is locally countable. By the [closed stationary subspace
theorem](w-group-closed-stationary-copy.md), $X$ contains a copy
of a stationary subset of $\omega_1$. This contradicts
[σ-discreteness](stationary-ordinals-not-sigma-discrete.md),
which passes to subspaces. $\blacksquare$
