---
property: path-connected
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.pathPreconnectedSpace
---
Each map $\varphi_i$ is continuous, being the composite of the inclusion of
$\mathbb{R} \times \{i\}$ in $\mathbb{R} \times I$ and the quotient map. Every point of the space
is $\varphi_i(x)$ for some $i \in I$ and $x \in \mathbb{R}$, and
$t \mapsto \varphi_i((1 - t)x + t)$ is a path from it to the point $1 = \varphi_i(1)$. So any two
points are joined by a path through the point $1$. $\blacksquare$
