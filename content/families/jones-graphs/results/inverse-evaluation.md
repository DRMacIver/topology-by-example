---
name: 'Discontinuity of inverse evaluation'
order: 38
status: lean
lean: TopologyByExample.JonesGraph.Example.not_inverse_evaluation
when: [additive]
---
## Statement

On an additive Jones graph $X$ the map $e\mapsto e^{-1}(0)$
from $\mathrm{Homeo}(X)$ with the compact-open topology to $X$
is discontinuous at the identity.

## Proof

*Choosing a band.* Use the [compact test for inverse evaluation](../../../theorems/inverse-evaluation-compact-test.md)
with $V=\{(x,y)\in X:y<1\}$. Take any compact $K\subseteq X$
and neighbourhood $U$ of the origin. Put $\pi(x,y)=x$. Some open
interval about $0$ meets $\pi[K]$ only at coordinates of points
in $U$. Indeed the projection of $K\setminus\operatorname{int}U$
is compact and misses $0$. Since $K$ is [countable](compact.md),
inside this interval we can choose closed intervals $[a,b]$
and $[c,d]$ of positive length disjoint from $\pi[K]$, with
$b<0<c$.

*Moving a preimage.* By [density](dense.md) choose $y\in X$
with first coordinate $t\in(b,c)$ and second coordinate above $1$.
For a sufficiently small positive rational $r<1$, the affine map
$v\mapsto r(v-y)$ sends $K$ into $U$ by compactness. We can also
require that its horizontal map $q(x)=r(x-t)$ sends $[b,c]$
into itself, since both endpoints tend to zero as $r$ tends to zero.

Use the [localized contraction](local-contraction.md) with these
parameters. Its lift $e$ sends $y$ to zero. Each point of $K$
is either fixed or has first coordinate in $[b,c]$. In the latter
case both the point and its image lie in $U$. Thus $e$ passes
the compact test even though $e^{-1}(0)=y\notin V$. $\blacksquare$
