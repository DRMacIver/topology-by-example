---
name: Semi-Hausdorff spaces with open orbits and commuting homeomorphisms are Hausdorff
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, semi-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.OpenOrbitSeparation.hausdorff
---
## Statement

A [semi-Hausdorff](../properties/semi-hausdorff.md) space with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [Hausdorff](../properties/t2.md).

## Proof

In fact two points $x,y$ that cannot be separated by disjoint open
neighbourhoods have identical membership in regular open sets.
The open orbits of $x$ and $y$ must intersect, so they are the same
orbit $O$. Write $y=g(x)$ for a homeomorphism $g$.

Take a regular open set $V$ containing $x$. For any $z\in O\cap V$
write $z=t(x)$ with $t$ a homeomorphism. The points $t(x)$ and $t(y)$
still cannot be separated by disjoint open neighbourhoods, so
$g(z)=g(t(x))=t(g(x))=t(y)\in\overline V$.
Thus $g[O\cap V]$ is an open neighbourhood of $y$ contained in
$\overline V$. Regular openness gives $y\in V$. Interchanging $x$
and $y$ proves the claim.

In a semi-Hausdorff space a regular open set distinguishes any two
distinct points. They must therefore have disjoint open neighbourhoods.
$\blacksquare$
