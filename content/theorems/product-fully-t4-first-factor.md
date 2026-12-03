---
name: A fully T₄ product with nonempty second factor has fully T₄ first factor
kind: transfer
operator: product
clauses:
  - [~result.fully-t4, arg1.fully-t4]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.fullyT4Space_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.fullyT4Space_of_prod_left (Y := Y)"
---
## Statement

If $X\times Y$ is [fully T₄](../properties/fully-t4.md) and $Y$ is nonempty,
then $X$ is fully T₄.

## Proof

Because $Y$ is nonempty, we may choose $y \in Y$. The continuous section
$x \mapsto (x, y)$ and the first projection $X \times Y \to X$ exhibit $X$ as a
retract of $X \times Y$. By
[inheritance by continuous retracts](retract-fully-t4.md), $X$ is fully T₄.
$\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty
and hence fully T₄ for every space $X$.
