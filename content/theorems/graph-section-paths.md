---
name: 'Joining points of a graph via a section'
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.isPathConnected_graph_of_section
---
## Statement

Suppose $A\subseteq X$ is nonempty and path connected, $F(x)\subseteq Y$
is path connected for each $x\in A$, and $s:A\to Y$ is continuous with
$s(x)\in F(x)$. Then $\{(x,y):x\in A,\ y\in F(x)\}$ is nonempty and path connected.

## Proof

The section supplies a point. Take $(x,y)$ and $(x',y')$ in the graph. In the first fibre move
from $y$ to $s(x)$. Follow the section along a path from $x$ to $x'$ in
$A$. In the last fibre move from $s(x')$ to $y'$. Concatenate the three
paths. $\blacksquare$
