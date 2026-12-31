---
name: 'Overlapping sets whose sample images require a long walk'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.walk_obstruction
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.

Consider an open cover $(U_i)$ of $K$ by connected open subsets of
the plane. For each $i$ take $s_i\in K\cap U_i$ and $d_i\le R$
such that $|u-v|<d_i$ for all $u,v\in U_i$. A *walk* from $p$ to
$q$ is a list $i_0,\ldots,i_n$ with $p\in U_{i_0}$, $q\in U_{i_n}$
and $U_{i_k}\cap U_{i_{k+1}}\ne\varnothing$ whenever $k<n$.

There are $i,j$ with $U_i\cap U_j\ne\varnothing$ such that every
walk from $f(s_i)$ to $f(s_j)$ satisfies
$$
 \sum_{k=0}^n d_{i_k}>a/2.
$$

## Proof

Put $U=\bigcup_i U_i$ and, for $x\in K$, put
$V_x=\bigcup_{s_i=x}U_i$. The $V_x$ cover $U$ and
$V_x\subseteq B(x,R)$. By the
[cover obstruction](planar-cover-detours.md) there are $x,y\in K$
with a point $z\in V_x\cap V_y$ for which no path joins the images
in $U\cap B(f(x),a/2)$. Take $i,j$ with $s_i=x$, $s_j=y$ and
$z\in U_i\cap U_j$.

For any such walk the union of the visited sets is open and
connected. Starting at $f(x)$ and choosing a point in each
successive intersection shows by the triangle inequality that
every point of the union has distance less than $\sum_k d_{i_k}$
from $f(x)$. If the sum were at most $a/2$, the union would
give a path from $f(x)$ to $f(y)$ in the forbidden set, since
connected open subsets of the plane are path connected.
$\blacksquare$
