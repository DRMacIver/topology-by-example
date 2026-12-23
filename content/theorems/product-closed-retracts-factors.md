---
name: Closed retracts pass from a nonempty product to its factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.closed-retracts, arg1.closed-retracts]
  - [~result.closed-retracts, arg2.closed-retracts]
status: lean
lean: TopologyByExample.closedRetracts_of_prod_left
lean_proof: >-
  ⟨TopologyByExample.closedRetracts_of_prod_left, TopologyByExample.closedRetracts_of_prod_right⟩
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is nonempty and [has closed retracts](../properties/closed-retracts.md),
then $X$ and $Y$ have closed retracts.

## Proof

Let $r:X\to X$ be a retraction onto $A$. Then $(x,y)\mapsto(r(x),y)$ is a retraction of $X\times Y$ onto $A\times Y$, so
$A\times Y$ is closed. Fix $y\in Y$. The set $A$ is the preimage of $A\times Y$ under the continuous map
$x\mapsto(x,y)$, so $A$ is closed. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
