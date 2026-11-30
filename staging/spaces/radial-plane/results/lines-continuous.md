---
name: Every line is continuous
status: lean
lean: TopologyByExample.RadialPlane.continuous_line
order: 1
---
## Statement

For all $p, v \in \mathbb{R}^2$, the map $t \mapsto p + tv$ from $\mathbb{R}$ to the radial plane is
continuous.

## Proof

If $U$ is open, its preimage is open: for $v \neq 0$ it is the intersection of $U$ with the line
through $p$ in direction $v$, transported to $\mathbb{R}$, and for $v = 0$ it is empty or all of
$\mathbb{R}$. $\blacksquare$
