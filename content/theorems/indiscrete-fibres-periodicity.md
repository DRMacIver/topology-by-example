---
name: Periodicity of homeomorphisms for nearly constant finite fibre sizes
kind: general
concerns:
  properties: [artinian, t0, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.periodic_iff
---
## Statement

Let $Y$ have [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over an [Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space $X$. Suppose their sizes are bounded by a natural number $n$
and constant off a finite set of points of $X$.
Then the [homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md)
in $Y$ exactly when it is torsion in $X$.

## Proof

Every homeomorphism of $Y$ induces one of $X$. If the latter is
periodic, some positive power of the original homeomorphism preserves
each fibre. Its action on each fibre has order dividing $n!$, so
the original homeomorphism is periodic as well.

Conversely, let $g$ be a homeomorphism of $X$. The exceptional set
is contained in a finite union of orbits, each finite because $X$
is Artinian and T₀. Thus some positive power of $g$ fixes the
exceptional set pointwise. It preserves all fibre sizes and so
[lifts to a homeomorphism of $Y$](indiscrete-fibres-fixed-points.md).
If this lift is periodic then a further positive power induces the
identity on $X$, as required. $\blacksquare$
