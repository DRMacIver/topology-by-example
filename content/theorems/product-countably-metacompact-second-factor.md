---
name: A countably metacompact product has a countably metacompact second factor if the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countably-metacompact, arg2.countably-metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_prod_right
---
## Statement

If $X \times Y$ is [countably metacompact](../properties/countably-metacompact.md) and $X$ is
nonempty, then $Y$ is countably metacompact.

## Proof

Choose $x\in X$. The second projection $X\times Y\to Y$ and its
continuous section $y\mapsto (x,y)$ exhibit $Y$ as a
[retract of a countably metacompact space](retract-countably-metacompact.md). $\blacksquare$
