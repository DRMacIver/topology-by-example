---
name: 'A path avoiding the duplicated points between its ends lifts with any choice of endpoints'
kind: general
concerns:
  properties: [path-connected, injectively-path-connected]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.lift_path
---
## Statement

Let $X$, $\pi:X\to M$ and $i:P\to M$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md).
Let $p:[0,1]\to M$ be continuous with $p(t)\notin i[P]$
for $0<t<1$. For any $x,y\in X$ with $\pi(x)=p(0)$ and
$\pi(y)=p(1)$ there is a path $q$ in $X$ from $x$ to $y$ with
$\pi\circ q=p$.

## Proof

Choose compact open sets $K,L\subseteq P$ whose charts $s_K,s_L$
have $x,y$ respectively in their images.
Use $s_K\circ p$ on $[0,1)$ and $s_L\circ p$ on $(0,1]$.
The two agree on $(0,1)$ because the path avoids all doubled
points there. They give a continuous map on an open cover of
the interval and have the required endpoint values.
$\blacksquare$
