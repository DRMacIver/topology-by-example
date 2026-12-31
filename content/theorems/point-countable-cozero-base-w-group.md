---
name: A point-countable cozero basis gives an embedding in a W-group
kind: general
concerns: {properties: [t0, point-countable-base, embeds-in-w-group]}
status: lean
lean: TopologyByExample.EmbedsInWGroup.of_coordinates
---
## Statement

Let $X$ be [$T_0$](../properties/t0.md) and let $f_i:X\to\mathbb R$
be continuous functions whose [cozero sets](../glossary/zero-and-cozero-sets.md) form a
[point-countable basis](../properties/point-countable-base.md),
counting the indices. Then $X$
[embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

The map $x\mapsto(f_i(x))_i$ is continuous. Every basic open set
is the inverse image of an open coordinate cylinder, so the map
induces the topology and is injective by $T_0$. The support at each
point is countable, so the map embeds $X$ in the $\Sigma$-product of
the real lines with centre zero. This is a
[topological $W$-group](sigma-products-w-spaces.md) under addition. $\blacksquare$
