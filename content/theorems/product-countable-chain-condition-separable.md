---
name: A separable factor preserves the countable chain condition
kind: transfer
operator: product
clauses:
  - [~arg1.countable-chain-condition, ~arg2.separable, result.countable-chain-condition]
  - [~arg1.separable, ~arg2.countable-chain-condition, result.countable-chain-condition]
status: lean
lean: TopologyByExample.ccc_prod_of_separable_right
lean_proof: |
  ⟨fun hX hY ↦ by
    let := hY
    exact TopologyByExample.ccc_prod_of_separable_right hX,
   fun hX hY ↦ by
    let := hX
    exact TopologyByExample.ccc_prod_of_separable_left hY⟩
---
## Statement

If one factor is [separable](../properties/separable.md) and the other
satisfies the [countable chain condition](../properties/countable-chain-condition.md),
then their [product](../operators/product.md) satisfies the countable chain condition.

## Proof

Suppose $X$ satisfies the countable chain condition and $D$ is a countable
dense subset of $Y$. Let $\mathcal V$ be a pairwise disjoint family of
nonempty open subsets of $X\times Y$.

For each $d\in D$, consider the members of $\mathcal V$ meeting
$X\times\{d\}$. Their traces on this copy of $X$ are nonempty, open
and pairwise disjoint, so there are only countably many such members.
The projection of each $V\in\mathcal V$ onto $Y$ is nonempty and open,
so it meets $D$. Thus these countably many countable families cover
$\mathcal V$. Exchanging the factors by the coordinate swap gives the
other order. $\blacksquare$
