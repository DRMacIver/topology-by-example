---
name: Moving every movable point after adjoining a small rigid summand
kind: general
concerns:
  properties: [connected, rigid, homeomorphism-fixed-point-property]
  operators: [sum]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.disjoint_motion
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $Y$ is
[rigid](../properties/rigid.md), and $|Y|<|X|$. Let $f$ be a
homeomorphism of $X$ whose fixed points are fixed by every
homeomorphism of $X$. Extend it by the identity on $Y$ to a
homeomorphism of the [sum](../operators/sum.md) $X\sqcup Y$.
Its fixed points are fixed by all homeomorphisms of the sum.
They form a finite set if $\operatorname{Fix}(f)$ and $Y$ are finite.

## Proof

The [smaller rigid summand](sum-smaller-rigid-summand.md)
is fixed pointwise by all homeomorphisms of the sum, and each
restricts to a homeomorphism of $X$. Thus all fix every point
of $\operatorname{Fix}(f)\sqcup Y$. $\blacksquare$
