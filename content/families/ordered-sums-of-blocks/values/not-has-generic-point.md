---
property: has-generic-point
value: false
when: [no-greatest]
status: lean
lean: TopologyByExample.WordSum.not_hasGenericPoint
---
The space has no greatest element: if there is a last block, it has none, and otherwise every point
lies below a point of a later block. For every $x\in X$ there is therefore $y>x$, and the open set
$\{z:z\ge y\}$ does not contain $x$. So no set $\{x\}$ is dense. $\blacksquare$
