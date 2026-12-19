---
name: Cone blow-up of a non-Baire Lipham space
arity: 1
lean: TopologyByExample.LiphamCategoryCones.Space false {arg1}
notation: 'C_N({arg1})'
phrase: the cone blow-up of a non-Baire Lipham space with fibre {arg1}
---
## Definition

Use the [cone blow-up construction](baire-lipham-cone.md) with the following
choice of $M$. It is a nondegenerate separable metric
[biconnected](../properties/biconnected.md) space that fails the
[Baire property](../properties/baire.md). Every finite deletion leaves it
connected, and some countable $K\subseteq M$ meets the intersection of every
two nondegenerate connected subsets of $M$. Replace a point $p$ outside $K$ by
the fibre $X$ using the same curve and subspace topology. If no such $M$ exists
or $X$ has no dense sequence, take $X$ itself.

## Notes

The [properties of the blow-up](../theorems/nonbaire-lipham-cone-properties.md) include a
choice of $M$ under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
