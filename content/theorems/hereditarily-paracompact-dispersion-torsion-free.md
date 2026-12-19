---
name: Torsion-free fundamental groups under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [hereditarily-paracompact, t1, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.MonotoneLight.torsionFree_of_dispersion
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $a\in\pi_1(X,x)$ satisfy $a^n=1$ for a positive integer $n$. Regard
a loop representing $a$ as a map $f:S^1\to X$. Then $z\mapsto f(z^n)$
traverses the loop $n$ times, so there is a homotopy $H:I\times S^1\to X$
from this map to a constant.

Collapse the top of the cylinder to a point and identify $(0,z)$ with
$(0,w)$ whenever $z^n=w^n$. The resulting mapping cone $M$ is compact
Hausdorff, since the map
$$
 (t,z)\longmapsto\bigl(t,(1-t)z^n,t(1-t)z\bigr)
$$
into $I\times\mathbb C^2$ makes precisely these identifications.
The homotopy descends to $F:M\to X$, restricting to $f$ on the base
circle parametrised by $z^n\mapsto[(0,z)]$.

By [light factorisation](hereditarily-paracompact-light-factorisation.md),
write $F=q\circ p$ with $p:M\to Y$ and $q:Y\to X$ continuous, $Y$
compact Hausdorff and the fibres of $q$ totally disconnected. Thus $Y$
has [dimension at most one](light-map-countable-dispersion-dimension.md).
Let $g:S^1\to Y$ be the restriction of $p$ to the base circle. The map
$(t,z)\mapsto p([(t,z)])$ contracts $z\mapsto g(z^n)$. Hence
[$g$ is nullhomotopic](nullhomotopic-circle-power.md), so $f=q\circ g$
is freely nullhomotopic. Transporting along the path traced by the
basepoint identifies $a$ with the class of a constant loop, giving $a=1$.
$\blacksquare$
