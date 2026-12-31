---
name: 'Recovering $\alpha_1$ and $\alpha_{1.5}$ on product factors'
kind: transfer
operator: product
conditions: [arg2.nonempty]
exchange: true
clauses:
  - [~result.alpha-1, arg1.alpha-1]
  - [~result.alpha-1-5, arg1.alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.of_prod_left
lean_proof: >-
  ⟨TopologyByExample.Alpha.of_prod_left, TopologyByExample.Alpha.of_prod_left⟩
---
## Statement

If $Y$ is nonempty, each of [$\alpha_1$](../properties/alpha-1.md)
and [$\alpha_{1.5}$](../properties/alpha-1-5.md) passes from
$X\times Y$ to $X$. The same holds with the factors exchanged.

## Proof

Fix $y\in Y$. The map $x\mapsto(x,y)$ is an embedding. Both
[properties pass to subspaces](alpha-properties-hereditary.md),
and exchanging the coordinates gives the other order. $\blacksquare$
