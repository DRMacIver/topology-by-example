---
name: Point stabilisers in regular analytic countable dense homogeneous spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.stabilizer_iff
---
## Statement

Let $X$ be regular, [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
and a continuous image of a Polish space. Fix $p\in X$. Two points
different from $p$ can be matched by a homeomorphism fixing $p$ exactly
when they are in the same homeomorphism orbit in $X$ and either both
belong to the component of $p$ or both lie outside it.

## Proof

The space is separable. If the component of $p$ has a cut point, it
is [homeomorphic to the line](analytic-cdh-cut-component.md).
On the line any two ordered pairs of distinct points can be matched by
an affine homeomorphism. The [component criterion](separable-cdh-component-stabiliser.md)
therefore applies. $\blacksquare$
