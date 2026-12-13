---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.gapGrid_ultraconnectedSpace
---
## Proof

For any two points $x = (x_1, x_2)$ and $y = (y_1, y_2)$, the point $z = (\min(x_1, y_1), \min(x_2, y_2) - 2)$ satisfies $z \le x$ and $z \le y$. Because every open neighbourhood of $z$ is upward-closed, it contains both $x$ and $y$, so $z \in \overline{\{x\}} \cap \overline{\{y\}}$. Hence the space is ultraconnected. $\blacksquare$
