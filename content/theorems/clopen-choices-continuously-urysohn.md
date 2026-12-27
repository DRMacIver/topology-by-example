---
name: 'Choosing separating clopens locally constantly'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.UrysohnSeparators.strong_of_clopen
---
## Statement

Suppose $X$ is Hausdorff. For every ordered pair $(x,y)$ of
distinct points let $V(x,y)$ be a clopen set containing $x$ and
missing $y$. If the choice $V$ is locally constant on the deleted
square, $X$ is [continuously Urysohn](continuously-urysohn-weakly.md).

## Proof

Use the characteristic function of $V(x,y)$. It is continuous,
bounded by one and separates the two points. Near each pair the
function stays unchanged, so the assignment is continuous in the
uniform norm. $\blacksquare$
