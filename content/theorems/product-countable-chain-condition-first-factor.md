---
name: 'If a product satisfies the countable chain condition and its second factor is nonempty, its first factor satisfies it'
kind: transfer
operator: product
clauses:
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.ccc_of_ccc_prod_left
---
## Statement

If $X \times Y$ satisfies the [countable chain condition](../properties/countable-chain-condition.md) and $Y$ is nonempty, then $X$ satisfies the countable chain condition.

## Proof

The projection $X \times Y \to X$ is continuous, and it is surjective since $Y$ is nonempty. So $X$ satisfies the countable chain condition, by the theorem that [continuous images of spaces with the countable chain condition satisfy it](continuous-image-countable-chain-condition.md). $\blacksquare$

The condition is needed: if $Y$ is empty, then $X \times Y$ is empty, and so satisfies the countable chain condition, whatever $X$ is.
