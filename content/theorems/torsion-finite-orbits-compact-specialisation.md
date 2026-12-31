---
name: 'Specialisation to points with compact closure under a torsion homeomorphism group with finitely many orbits'
kind: general
concerns:
  properties: [torsion-homeomorphism-group, finitely-many-orbits, compact]
status: lean
lean: TopologyByExample.OnePointTests.compact_orbit_specialisation
---
## Statement

Suppose the homeomorphism group of $X$ is
[torsion](../properties/torsion-homeomorphism-group.md) and has
[finitely many orbits](../properties/finitely-many-orbits.md).
Every singleton closure contains a point whose singleton closure
is [compact](../properties/compact.md).

## Proof

Write $p\le q$ if $p\in\overline{\{q\}}$.
If $p\le f(p)$ for a homeomorphism $f$, then
$p\le f(p)\le f^2(p)\le\cdots\le f^n(p)=p$ for some $n>0$.
Thus comparable points in an orbit are topologically indistinguishable.

Starting at any point, descend strictly in this preorder as long
as possible. Each step uses a new orbit, so this process stops at
a point $p$. Every point below $p$ is topologically indistinguishable
from it. Hence any open neighbourhood of $p$ covers
$\overline{\{p\}}$, proving compactness. $\blacksquare$
