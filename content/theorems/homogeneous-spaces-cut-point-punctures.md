---
name: The two components left by a cut point in a homogeneous space
kind: general
status: lean
lean: TopologyByExample.HomogeneousCuts.exists_exact_two_components_of_cutPoint_of_uncountable
concerns:
  properties: [connected, homogeneous, separable, t1, has-cut-point, countable, baire]
---
## Statement

Suppose $X$ is an uncountable [separable](../properties/separable.md)
[homogeneous](../properties/homogeneous.md) [$T_1$](../properties/t1.md)
space with a [cut point](../properties/has-cut-point.md). Removing any
point leaves exactly two connected components, both open in $X$.

The same conclusion holds if $X$ is [Baire](../properties/baire.md)
in place of the uncountability assumption.

## Proof

By homogeneity every point is a cut point. Since $X$ is connected and
uncountable, we can [choose a point](countable-three-part-punctures.md)
$x$ such that $X\setminus\{x\}$ admits no partition into three nonempty
sets open in $X$.

Separate $X\setminus\{x\}$ into two nonempty disjoint open sets $A,B$.
Both are open in $X$ since $X$ is $T_1$. If either were disconnected,
splitting it in two would give a forbidden partition. Thus $A$ and $B$
are connected, and no connected subset of the punctured space meets
both. These are precisely its components. Homogeneity carries this
partition to every other puncture.

Finally, having a cut point makes $X$ connected and nontrivial. Thus
no singleton is open, since each is closed. If $X$ were countable,
the complements of its singletons would be a countable family of dense
open sets with empty intersection, contradicting the Baire property.
$\blacksquare$
