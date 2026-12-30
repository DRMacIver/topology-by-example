---
name: 'Bijections between closed discrete subsets of a countable crowded homogeneous zero-dimensional T₁ space extend to homeomorphisms'
kind: general
concerns:
  properties: [countable, homogeneous, zero-dimensional, t1, has-isolated-point, nodec]
status: lean
lean: TopologyByExample.ShiftOrbit.Patches.extension
---
## Statement

Let $X$ be a nonempty [countable](../properties/countable.md),
[homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space
[without isolated points](../properties/has-isolated-point.md). Every
bijection between two closed discrete subspaces of $X$ extends to a
homeomorphism of $X$ onto itself. If $X$ is
[nodec](../properties/nodec.md), the same holds for every bijection
between two discrete subspaces.

## Proof

For closed discrete subspaces take both open
sets in the [matching theorem](matching-countable-open-subsets.md)
to be the whole space.

Every discrete set $D$ in $X$ is nowhere dense.
Indeed, if $D$ were dense on a nonempty open set, isolate a point
of $D$ there by an open neighbourhood. Removing the point would
leave a nonempty open set missing $D$. The nodec hypothesis
therefore makes every discrete set closed. $\blacksquare$

Finite subsets of a $T_1$ space are closed and discrete, so in particular
every bijection between two finite subsets of $X$ extends.
