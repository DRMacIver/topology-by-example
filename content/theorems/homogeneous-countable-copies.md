---
name: 'Countable sums of a crowded homogeneous space'
kind: general
concerns:
  properties: [countable, homogeneous, zero-dimensional, t1, has-isolated-point]
status: lean
lean: TopologyByExample.ShiftOrbit.Patches.copies
---
## Statement

Let $X$ be a [countable](../properties/countable.md),
[homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space without isolated points. For
every nonempty countable discrete space $I$,
$$
X\cong I\times X.
$$

## Proof

For nonempty $X$ the product is countable, crowded and $T_1$.
Clopen sets inside the open slices $\{i\}\times X$ form a base.
Permuting the slices and acting by the homeomorphisms of $X$
proves homogeneity. The product and one of its slices are nonempty
countable open subsets of the product, so the
[matching theorem](matching-countable-open-subsets.md) gives a
homeomorphism. The empty case is immediate. $\blacksquare$
