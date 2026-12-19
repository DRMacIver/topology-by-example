---
name: Minimal specialisations under periodic homeomorphisms
kind: general
concerns:
  properties: [torsion-homeomorphism-group, finitely-many-orbits]
status: lean
lean: TopologyByExample.OrbitMinima.minimal
---
## Statement

In a space $X$ with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md), every
$x\in X$ has a specialisation $y\in\overline{\{x\}}$ such that all points
of $\overline{\{y\}}$ are topologically indistinguishable from $y$.

## Proof

Write $a\le b$ if $a\in\overline{\{b\}}$. If $a\le b$ and a homeomorphism
$g$ sends $a$ to $b$, take $n>0$ with $g^n$ the identity. Then
$$
a\le g(a)\le\cdots\le g^n(a)=a,
$$
so $b\le a$ as well.

Starting at $x$, move to a strictly smaller point whenever possible.
No orbit can occur twice in this descent, so it ends at a point $y$.
Every $z\le y$ then satisfies $y\le z$. The two points belong to
exactly the same open sets. $\blacksquare$
