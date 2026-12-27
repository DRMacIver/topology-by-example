---
name: Arcs in infinite powers of a cofinite space
kind: general
concerns:
  properties: [arc-connected, locally-arc-connected]
status: lean
lean: TopologyByExample.CofinitePower.exists_arc_in_box
---
## Statement

Give a set $X$ of cardinality at least $\mathfrak c$ the
[cofinite topology](../families/cofinite-topology/index.md).
Let $J$ be infinite and give $X^J$ the product topology.
For each $j\in J$ let $U_j\subseteq X$ have finite complement.
Any two distinct points $a,b$ in $\prod_j U_j$ are the endpoints
of an [arc](../properties/arc-connected.md) in this product of subsets.

## Proof

Put $I=[0,1]$. In one coordinate, write $p=a_j$, $q=b_j$.
A map $I\to U_j$ is continuous as soon as each fibre is closed.
Given disjoint closed sets $F,G,H$ with $0\in F$ and $1\in G$,
send them respectively to $p,q$ and a third value $r$ different
from both, then send the remaining points injectively into
$U_j\setminus\{p,q,r\}$. There is room by the cardinality hypothesis.
This works also for $p=q$, when their common fibre is $F\cup G$.

Choose $j_0$ with $a_{j_0}\ne b_{j_0}$. In that coordinate take
$F=[0,u]$, $G=[v,1]$, $H=\varnothing$, where $0<u<v<1$.
Avoiding one or the other endpoint value detects the open intervals
$[0,v)$ and $(u,1]$ as inverse images.

In any other coordinate we can realise as an open inverse image
any nonempty open $W\subseteq I$ containing either both endpoints
or neither. In the first case take $F=\{0\}$, $G=\{1\}$ and
$H=I\setminus W$, and avoid $r$. In the second choose $t\in W$,
split $I\setminus W$ to the left and right of $t$ into $F,G$, take
$H=\varnothing$ and avoid $\{p,q\}$.

Assign a distinct coordinate other than $j_0$ to each member $B$
of a countable base of nonempty open sets of $I$. For $B$ missing
the endpoints use $W=B$. If $0\in B$, use $W=B\cup(v,1]$.
Otherwise, if $1\in B$, use $W=B\cup[0,u)$. In each unused coordinate
take any of the continuous maps above with the prescribed endpoints.

These maps give a continuous map into $\prod_j U_j$. Its open inverse
images form the whole topology of $I$. At interior points use base
members avoiding both endpoints. At zero intersect the enlarged set
with $[0,v)$, and at one intersect with $(u,1]$, taking the initial
base member small enough to miss the other endpoint. Since $I$ is
$T_0$, these inverse images also distinguish its points. The map is
therefore an embedding with endpoints $a,b$. $\blacksquare$
