---
value: false
status: lean
lean: TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
---
## Proof

Suppose $X$ locally connected; then the component $K$ of a point $y \in C_1$ is open. Every point
$q$ of the outer circle forms an open and closed set, so $K$ lies in $X \setminus \{q\}$. So $K$
contains no point of the outer circle. But by the
[description of the neighbourhoods](results/neighbourhoods.md), $K$ contains every point other than
$\rho(y)$ over some neighbourhood $W$ of $y$ in $C_1$, and $W$ contains a point $z \ne y$, since the
circle has no isolated points; then $\rho(z) \in K$, a contradiction. $\blacksquare$
