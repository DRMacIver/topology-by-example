---
name: 'If a countable power satisfies the countable chain condition, so does the space'
kind: transfer
operator: countable-power
clauses:
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
status: lean
lean: TopologyByExample.ccc_of_ccc_pi_nat
---
## Statement

If $X^{\mathbb{N}}$ satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ satisfies the countable chain condition.

## Proof

The projection $\pi_0 : X^{\mathbb{N}} \to X$, $(x_n) \mapsto x_0$, is continuous, and it is surjective, since each $x \in X$ is the image of the constant sequence $(x, x, \dots)$. So $X$ satisfies the countable chain condition, by the theorem that [continuous images of spaces with the countable chain condition satisfy it](continuous-image-countable-chain-condition.md). $\blacksquare$
