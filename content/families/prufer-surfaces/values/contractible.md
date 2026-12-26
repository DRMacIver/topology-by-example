---
property: contractible
value: true
status: lean
lean: TopologyByExample.Pruefer.contractible
lean_proof: TopologyByExample.Pruefer.contractible A
references:
  - source: baillif-2025-non-metrizable-manifolds
    locator: '§5, p. 316, immediately before Example 5.1'
    note: 'Recalls contractibility of the surfaces with boundary.'
---
First move the whole surface into $H$. For $0\le t\le 1$ and
$y\ge 0$ set
$$
w=1-2t-y,\qquad q=\frac{\sqrt{w^2+4y}+w}2,\qquad
r=\frac{\sqrt{w^2+4y}-w}2.
$$
Both $q$ and $r$ are continuous and nonnegative, with $qr=y$.
In each [chart](../index.md) send $(s,y)$ to $(sq,r)$. On $H$ this
means sending $(x,y)$ to $(x,r)$, since $r>0$ there and
$a+sqr=a+sy$. Thus the maps agree on overlaps and together define
a continuous homotopy, also when $A$ is empty.

At $t=0$ one has $q=1$ and $r=y$, so the initial map is the identity.
At $t=1$ one has $w<0$, so $r>0$ even when $y=0$. The final map
therefore lands in the convex set $H$ and can be contracted there.
$\blacksquare$
