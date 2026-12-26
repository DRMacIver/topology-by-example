---
name: Four-dimensional Euclidean charts
order: 1
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.charts
---
## Statement

Every point of $M$ has an open neighbourhood homeomorphic to an open
subset of $\mathbb R^4$.

## Proof

Write $U=\{(a,b)\in M:a\ne x\}$ and $V=\{(a,b)\in M:b\ne y\}$.
These are open. Neither lower skeleton contains its cell centre.
A point $c(u,t)$ has first coordinate $x$ exactly when $t=0$ and second
coordinate $y$ exactly when $t=1$. Thus $U,V$ cover $M$.

Consider the first projection $M\to P$. Over $a\in A$ the only
point is $(a,y)$, since a value of $\varphi$ in $A$ requires a boundary
parameter. If $a$ is in the open cell and differs from $x$, its unique
preimage in that cell's disk is a vector $v$ with $0<\|v\|<1$.
Necessarily $t=\|v\|$ and $u=v/t$. Conversely these choices give a point
over $a$. The projection also hits $x$ since $B$ is nonempty.
It is a closed map by [compactness](../compact.md) and the Hausdorff
property of $P$. Therefore it restricts to a homeomorphism
$U\cong P\setminus\{x\}$. Indeed the image of the intersection of
a closed set with $U$ is its image intersected with $P\setminus\{x\}$.
Interchanging the two projections and replacing $t$ by $1-t$ gives
$V\cong Q\setminus\{y\}$.

The two [open cells](../index.md) give charts of dimension four.
These charts can be moved to any point by the
[homogeneity of $P$](../../complex-projective-plane/homogeneous.md)
and by independent rotations of the two spheres in $Q$.
Restricting to the punctured summands and using the two homeomorphisms
gives the desired charts. $\blacksquare$
