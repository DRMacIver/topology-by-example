---
name: Compact point closures from pseudonormality and periodic homeomorphisms
kind: general
concerns:
  properties: [torsion-homeomorphism-group, finitely-many-orbits, pseudonormal, compact]
status: lean
lean: TopologyByExample.OrbitMinima.compact_closure
---
## Statement

In a [pseudonormal](../properties/pseudonormal.md) space $X$ with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md), the
closure of every singleton is [compact](../properties/compact.md).

## Proof

Every class of topologically indistinguishable points is finite. An
infinite class would admit a shift on a copy of $\mathbb Z$ fixing all
other points. This would preserve every open set and give a homeomorphism
of infinite order.

Fix $x\in X$ and take a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
$y$ of $x$. Put $F=\overline{\{y\}}$, a finite set of indistinguishable
points. For $z\in\overline{\{x\}}$, the closed sets $F$ and
$\overline{\{z\}}$ must meet. Otherwise pseudonormality would give them
disjoint open neighbourhoods, both containing $x$. Thus
$y\in\overline{\{z\}}$, since closed sets contain whole classes of
indistinguishable points.

Consequently any member of an open cover containing $y$ covers
$\overline{\{x\}}$. $\blacksquare$
