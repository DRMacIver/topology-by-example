---
name: A metacompact product has a metacompact first factor if the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.metacompact, arg1.metacompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.metacompactSpace_of_prod_left
---
## Statement

If $X \times Y$ is [metacompact](../properties/metacompact.md) and $Y$ is
nonempty, then $X$ is metacompact.

## Proof

Because $Y$ is nonempty, we may choose $y \in Y$. The first projection
$X \times Y \to X$ and its continuous section $x \mapsto (x, y)$ exhibit $X$ as
a [retract of a metacompact space](retract-metacompact.md), so $X$ is
metacompact. $\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty
and hence metacompact for every space $X$.
