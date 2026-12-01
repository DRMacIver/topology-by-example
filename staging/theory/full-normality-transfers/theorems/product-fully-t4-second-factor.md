---
name: A fully T₄ product with nonempty first factor has fully T₄ second factor
kind: transfer
operator: product
clauses:
  - [~result.fully-t4, arg2.fully-t4]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.fullyT4Space_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.fullyT4Space_of_prod_right (X := X)"
---
## Statement

If $X\times Y$ is [fully T₄](../properties/fully-t4.md) and $X$ is nonempty,
then $Y$ is fully T₄.

## Proof

Choose $x\in X$. The continuous maps $y\mapsto(x,y)$ and the second projection
exhibit $Y$ as a retract of the product. Apply
[inheritance by continuous retracts](retract-fully-t4.md). $\blacksquare$
