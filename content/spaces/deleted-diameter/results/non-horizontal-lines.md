---
name: Lines that are not horizontal are continuous
status: lean
lean: TopologyByExample.DeletedDiameter.continuous_line
order: 2
---
## Statement

For $p, v \in \mathbb{R}^2$ with $v_2 \neq 0$, the map $t \mapsto p + tv$ from $\mathbb{R}$ to the
deleted diameter topology is continuous.

## Proof

Let $q = p + t_0 v$ and $r > 0$. For $t$ near $t_0$ the point $p + tv$ lies in $D_r(q)$, and for
$t \neq t_0$ its second coordinate $q_2 + (t - t_0) v_2$ differs from $q_2$, so it lies in
$B_r(q)$. $\blacksquare$
