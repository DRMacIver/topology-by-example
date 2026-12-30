---
name: 'Lifting a path with arbitrary choices over its endpoints'
kind: general
concerns:
  properties: [path-connected, injectively-path-connected]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.lift_path
---
## Statement

For [duplication in compact open patches](compact-open-patch-duplication.md),
let $p:[0,1]\to M$ be continuous with $p(t)\notin i[P]$
for $0<t<1$. Choose any $x,y\in X$ projecting to $p(0)$ and
$p(1)$ respectively. There is a path $q$ from $x$ to $y$ with
$\pi\circ q=p$.

## Proof

Choose charts $s_K,s_L$ through $x,y$ respectively.
Use $s_K\circ p$ on $[0,1)$ and $s_L\circ p$ on $(0,1]$.
The two agree on $(0,1)$ because the path avoids all doubled
points there. They give a continuous map on an open cover of
the interval and have the required endpoint values.
$\blacksquare$
