---
name: Eight-dimensional Euclidean charts
order: 1
status: lean
lean: TopologyByExample.CWConnectedSum.Quaternionic.charts
---
## Statement

Each point of $M$ has a neighbourhood homeomorphic to an open
subset of $\mathbb R^8$.

## Proof

Let $U,V$ be the open subsets where the first coordinate differs
from $x$ and the second differs from $y$, respectively.
These cover $M$, since $c(u,t)$ has first coordinate $x$ only when
$t=0$ and second coordinate $y$ only when $t=1$.

The first projection takes $U$ bijectively onto $P\setminus\{x\}$.
Over $a\in A$ there is just $(a,y)$, since $\varphi(tu)\in A$
requires $t=1$. Every other $a\ne x$ has a unique interior
parameter $v$ in the first characteristic disk. The point over
it is $c(v/\|v\|,\|v\|)$. The projection is closed by
[compactness](../compact.md) and [Hausdorffness](../../quaternionic-projective-plane/t2.md).
Its restriction over $P\setminus\{x\}$ is thus a closed bijection,
hence a homeomorphism. Exchanging the factors and replacing $t$
by $1-t$ gives $V\cong Q\setminus\{y\}$.

Both $P$ and $Q$ have open eight-cells. Move one such chart to any
point of $P$ by [projective homogeneity](../../quaternionic-projective-plane/homogeneous.md),
and to any point of $Q$ by independent rotations of the two spheres.
Restricting the charts to the punctured summands gives the required
charts on $U,V$. $\blacksquare$
