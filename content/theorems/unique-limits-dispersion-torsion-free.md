---
name: "Torsion-free fundamental groups under unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DispersionCompact.torsionFree
---
## Statement

Every space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $a\in\pi_1(X,x)$ satisfy $a^n=1$ for some positive integer $n$.
Identifying the endpoints of a representative loop gives a map
$f:S^1\to X$. The map $z\mapsto f(z^n)$ traverses this loop $n$ times.
A based contraction of that traversal descends to a homotopy
$H:I\times S^1\to X$ from $z\mapsto f(z^n)$ to a constant map.

Apply [compact factorisation](unique-limits-dispersion-factor.md) to
the map on $S^1\sqcup(I\times S^1)$ given by $f$ and $H$. Write
$f=i\circ g$ and $H=i\circ G$ with the same continuous injection
$i:K\to X$. Injectivity implies $G(0,z)=g(z^n)$ and $G(1,z)$ is
independent of $z$. Since $K$ is compact Hausdorff of dimension at most
one, [detection after a finite covering](nullhomotopic-circle-power.md)
shows that $g$ is nullhomotopic. Thus $f$ is freely nullhomotopic.

Cut this last homotopy along the path traced by the basepoint.
The boundary of the resulting square traces the original loop, the
basepoint path, a constant loop and the reverse basepoint path. Since
it extends across the square, cancelling the path with its reverse
gives $a=1$. $\blacksquare$
