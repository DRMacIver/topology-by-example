---
property: developable
value: true
status: lean
lean: TopologyByExample.Pruefer.developable
lean_proof: 'TopologyByExample.Pruefer.developable A'
---
At stage $n$ put $\delta=1/(n+1)$. On $H$ take all open balls of
radius $\delta$ in the coordinates $(x/y,y)$. For each $a\in A$ and
$s\in\mathbb R$ add the image under $\varphi_a$ of the open ball of
radius $\delta$ about $(s,0)$ in the closed half-plane. Use the maximum
metric in both coordinate systems.

A point of $H$ with height at least $\delta$ lies only in balls of the
first kind, and its star is contained in the ball about it of radius
$2\delta$. The only sets of the cover containing $[a,s]$ come from
the chart at $a$, so its star lies in the image of the ball of radius
$2\delta$ about $(s,0)$. These stars form a neighbourhood base at
each point. $\blacksquare$
