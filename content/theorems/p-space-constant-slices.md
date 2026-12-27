---
name: 'P-spaces and targets with a $G_\delta$ diagonal'
kind: general
concerns: {properties: [gdelta-diagonal, p-space, lindelof]}
status: lean
lean: TopologyByExample.SigmaStability.of_diagonal
---
## Statement

Let $X$ be Lindelöf, $H$ a P-space and $Z$ a space with a
$G_\delta$ diagonal. For any continuous $f:X\times H\to Z$,
the map $h\mapsto f(-,h)$ is locally constant.

## Proof

Fix $h\in H$. For each open set $O$ in a countable sequence
whose intersection is the diagonal, consider the open set of
$(x,k)$ with $(f(x,h),f(x,k))\in O$. It contains $X\times\{h\}$,
so choose an open rectangle inside it around each $(x,h)$.
The first factors of countably many rectangles cover $X$.
Intersect the second factors to obtain a neighbourhood of $h$
on which the condition holds for every $x$. Intersect again
over all $O$. Both intersections are neighbourhoods by the
P-space property. $\blacksquare$
