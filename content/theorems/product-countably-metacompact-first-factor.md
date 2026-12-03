---
name: A countably metacompact product has a countably metacompact first factor if the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_prod_left
---
## Statement

If $X \times Y$ is [countably metacompact](../properties/countably-metacompact.md) and $Y$ is
nonempty, then $X$ is countably metacompact.

## Proof

Because $Y$ is nonempty, we may choose $y \in Y$. The first projection
$X \times Y \to X$ and its continuous section $x \mapsto (x, y)$ exhibit $X$ as
a [retract of a countably metacompact space](retract-countably-metacompact.md),
so $X$ is countably metacompact. $\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty
and hence countably metacompact for every space $X$.
