---
name: Open projection from the graph of a lower semicontinuous multifunction
kind: general
status: lean
lean: TopologyByExample.CountableSelection.isOpenMap_graph
---
## Statement

A multifunction $F:Y\to\mathcal P(X)$ is lower semicontinuous if
$\{y:F(y)\cap U\ne\varnothing\}$ is open for each open $U\subseteq X$.
For such a multifunction, the projection of its graph
$\Gamma=\{(y,x):x\in F(y)\}$ onto the first coordinate is an open map
to $Y$. Give $\Gamma$ the subspace topology from $Y\times X$.

## Proof

For open $V\subseteq Y$ and $U\subseteq X$, the set
$\Gamma\cap(V\times U)$ projects to the open set
$V\cap\{y:F(y)\cap U\ne\varnothing\}$. These traces of rectangles
form a base, and projection preserves unions. $\blacksquare$
