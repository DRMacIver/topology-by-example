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

Because $X$ is nonempty, we may choose $x \in X$. The second projection
$X \times Y \to Y$ and its continuous section $y \mapsto (x, y)$ exhibit $Y$ as
a [retract of a metacompact space](retract-metacompact.md), so $Y$ is
metacompact. $\blacksquare$

Nonemptiness of $X$ is necessary: if $X$ is empty, then $X \times Y$ is empty
and hence metacompact for every space $Y$.
