---
name: 'If a product satisfies the countable chain condition and its first factor is nonempty, its second factor satisfies it'
kind: transfer
operator: product
clauses:
  - [~result.countable-chain-condition, arg2.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ccc_of_ccc_prod_right
---
## Statement

If $X \times Y$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) and $X$ is nonempty, then $Y$ satisfies the countable chain condition.

## Proof

The projection $X \times Y \to Y$ is continuous, and it is surjective since $X$ is nonempty. So $Y$ satisfies the countable chain condition, by the theorem that [continuous images of spaces with the countable chain condition satisfy it](continuous-image-countable-chain-condition.md). $\blacksquare$

The condition is needed: if $X$ is empty, then $X \times Y$ is empty, and so satisfies the countable chain condition, whatever $Y$ is.
