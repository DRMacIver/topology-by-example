---
name: 'Lowering the endpoints of an injection'
kind: general
status: lean
lean: TopologyByExample.InitialRows.lower_endpoints
---
## Statement

Let $g:[0,1]\to Y$ be a continuous injection into any topological
space. Suppose $x,y$ are distinct points outside its image with
$x\in\overline{\{g(0)\}}$ and $y\in\overline{\{g(1)\}}$.
There is an injective path from $x$ to $y$ agreeing with $g$ on
$(0,1)$.

## Proof

Replace $g(0)$ by $x$ and $g(1)$ by $y$. The new map is injective
by the assumptions on the two points. Each open neighbourhood of $x$
contains $g(0)$, so it contains the image of a sufficiently small
initial interval under the new map. An open neighbourhood of $y$
contains $g(1)$ and hence the image of a sufficiently small final
interval. Continuity on $(0,1)$ is unchanged. $\blacksquare$
