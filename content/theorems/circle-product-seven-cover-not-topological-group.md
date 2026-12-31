---
name: A circle product obstruction from a compact simply connected seven-manifold cover
kind: general
status: lean
lean: TopologyByExample.CompactGroup.not_group_circle_of_seven_cover
concerns:
  properties: [compact, t2, simply-connected, finite-dimensional, admits-topological-group-structure]
---
## Statement

Suppose a [Hausdorff](../properties/t2.md) space $X$ has a surjective
covering $q:Y\to X$ by a [compact](../properties/compact.md)
[simply connected](../properties/simply-connected.md) space locally
homeomorphic to $\mathbb R^7$. If $S^1\times X$ has
[finite covering dimension](../properties/finite-dimensional.md), then it
[admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Suppose $G=S^1\times X$ is a topological group. It is compact and connected
since $X$ is a continuous image of $Y$. Write $p$ for the first projection
and $a=p(1)$. By the [circle factor theorem](compact-group-circle-factor.md)
there is a continuous character
$$
\chi(g)=p(g)a^{-1}e^{ib(g)}
$$
with $b:G\to\mathbb R$ continuous. Its kernel $K$ is a retract of $G$,
hence compact and connected, and $G$ is homeomorphic to $S^1\times K$.

*Logarithms on the second factor.* Every continuous
$f:X\to\mathbb C^\times$ has a continuous logarithm. Indeed $f\circ q$
has a continuous logarithm $L$ by simple connectivity and local path
connectivity of $Y$. Given $y,y'$ over the same point, lift $q$ along
itself to obtain a continuous $\tau:Y\to Y$ taking $y$ to $y'$ with
$q\circ\tau=q$. The difference $L\circ\tau-L$ is constant, taking
values in $2\pi i\mathbb Z$. A nonzero constant $c$ would make
$\operatorname{Re}(L/c)$ increase by one under $\tau$, impossible at
a maximum on the compact space $Y$. Thus $L$ descends through $q$.

*Characters of the kernel.* Let $r:G\to K$ be the retraction and
$\psi:K\to\mathbb C^\times$ a continuous character. The function
$$
(t,x)\longmapsto \psi(r(ae^{it},x))
$$
on $\mathbb R\times X$ has a
[continuous logarithm](continuous-logarithms-on-products.md), since its
restrictions in each direction do and $X$ is compact. For $k=(z,x)\in K$
we have $z=ae^{-ib(k)}$. Restricting the logarithm along
$k\mapsto(-b(k),x)$ gives a continuous logarithm of $\psi$. Normalise it
to vanish at $1$. It is additive since its failure of additivity is
continuous on $K^2$ with values in $2\pi i\mathbb Z$ and vanishes at
$(1,1)$. Compactness makes it bounded and therefore zero.

*The dimension obstruction.* The space $X$ is locally Euclidean since
$q$ is a covering. Thus $G$ is locally connected and has a
[faithful finite-dimensional unitary representation](compact-group-faithful-unitary-representation.md).
Restrict this representation to $K$. The Lie algebra of the resulting
closed matrix group has dimension seven, since its local exponential
coordinates together with a circle chart give a chart of the
eight-manifold $S^1\times K$. This contradicts the
[Lie algebra argument for the seven-sphere](../spaces/seven-sphere/admits-topological-group-structure.md).
Indeed the absence of nontrivial characters forces the centre of the Lie
algebra to vanish, and the resulting nondegenerate Killing form rules
out dimension seven. $\blacksquare$
