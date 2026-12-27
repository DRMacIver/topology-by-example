---
name: 'Deformation into a finite subspace'
kind: general
concerns:
  properties: [submaximal, locally-connected, compact, t2]
status: lean
lean: TopologyByExample.SubmaximalSpace.finite_image_rel
---
## Statement

Let $P$ be [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md) and
[locally connected](../properties/locally-connected.md).
Every continuous map $f:P\to X$ into a
[submaximal](../properties/submaximal.md) space is homotopic to a
map with finite image. If $f$ is constant on a closed set $B$,
the homotopy may be taken relative to $B$.

## Proof

Order $X$ by $x\le y$ if $x\in\overline{\{y\}}$.
There are only [finitely many](submaximal-compact-nonisolated.md)
values $x$ of $f$ which are nonisolated in $X$.
Each of these points is [closed](submaximal-implies-t-half.md),
so its fibre $F_x$ is closed. The
[open set](submaximal-cone-preimages.md)
$U_x=\{p:x\le f(p)\}$ contains $F_x$ and misses every other such fibre.
If $B$ has isolated image, remove $B$ from every $U_x$.

Choose pairwise disjoint closed neighbourhoods $K_x$ of the fibres
with $K_x\subseteq U_x$. Indeed, use normality of $P$ successively,
removing the previously chosen closed neighbourhoods before shrinking
the next open set about its fibre.

Define $g$ to equal $x$ on $K_x$ and $f$ on the remainder.
For open $V\subseteq X$,
$$
g^{-1}(V)=f^{-1}(V)\setminus\bigcup_{x\notin V}K_x,
$$
since $f(K_x)\subseteq\mathord{\uparrow}x$ and open sets are upper
sets. This proves continuity. The complement of the union of the
interiors of the $K_x$ is compact and $f$ maps it into isolated
points. Its image is compact discrete and hence finite, so the
whole image of $g$ is finite.

We have $g=f$ on $B$, since $B$ either misses all the $K_x$ or lies
in a single fibre. As $g(p)\le f(p)$, the homotopy equal to $f$
until the last instant and to $g$ then is continuous. The inverse
image of $V$ is the union of $[0,1)\times f^{-1}(V)$ and
$[0,1]\times g^{-1}(V)$. $\blacksquare$
