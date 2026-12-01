---
name: A metacompact product has a metacompact second factor if the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.metacompact, arg2.metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.metacompactSpace_of_prod_right
---
## Statement

If $X \times Y$ is [metacompact](../properties/metacompact.md) and $X$ is
nonempty, then $Y$ is metacompact.

## Proof

Choose $x\in X$. The second projection $X\times Y\to Y$ and its
continuous section $y\mapsto (x,y)$ exhibit $Y$ as a
[retract of a metacompact space](retract-metacompact.md). $\blacksquare$
