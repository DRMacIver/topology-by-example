---
name: A smooth circle in a topological annulus
kind: general
concerns: {properties: [compact, locally-connected, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Atlas.annulus
---
## Statement

Write $B$ for the open unit disc in the plane. Suppose an open
neighbourhood $D$ of $S^1$ has an atlas of plane charts with $C^2$
changes of coordinates. The original plane coordinates need only
give the topology.

There are a plane homeomorphism $\varphi$ fixing zero and a
continuous $f\colon\mathbb C\to\mathbb R$ of class $C^2$ in this
atlas such that
$$
W=\varphi(S^1)\subseteq B,\qquad
\overline B\setminus D\subseteq\varphi(B).
$$
Each point of $W$ has a chart compatible with the atlas in which
$f-1$ is the vertical coordinate and $W$ is the horizontal axis.

## Proof

Choose $0\le r<1$ such that the closed disc of radius $r$ contains
$\overline B\setminus D$, by compactness. Apply the
[regular separator](surface-regular-separator.md) with
$K=\overline B$, $L=S^1$ and $O$ the complement of the closed
$r$-disc. Thus $f<1$ on that disc and $f>1$ on $S^1$.

The compact level $M=\overline B\cap\{f=1\}$ lies in $D\cap B$.
At each of its points $df$ is nonzero. Pair $f-1$ with a suitable
one of the two coordinates in a chart. By the inverse function
theorem these are local coordinates, so $M$ is locally a line and
in particular locally connected.

The component of $\mathbb C\setminus M$ containing zero stays
in the bounded set $B\cap\{f<1\}$, whose frontier lies in $M$.
Hence a [surrounding circle](jordan-filling-surrounding.md)
$W=\varphi(S^1)$ lies in $M$ with $\varphi(0)=0$. The closed
$r$-disc is connected and misses $W$, so it lies in $\varphi(B)$.

Finally $W$ is open in $M$. Indeed a small arc in $W$ about any
of its points maps continuously and injectively into the horizontal
axis of a level chart. This gives a neighbourhood on that line by
strict monotonicity. Shrinking the chart therefore gives the desired
description of $W$. $\blacksquare$
