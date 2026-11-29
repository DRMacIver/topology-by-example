---
value: false
status: lean
lean: TopologyByExample.LexicographicSquare.not_countableChainCondition
---
## Proof

For $x \in I$ let $V_x = \{x\} \times (0, 1)$. This is the open interval
between $(x, 0)$ and $(x, 1)$: the points strictly between them are exactly the
$(x, t)$ with $0 < t < 1$. So the $V_x$, $x \in I$, are uncountably many
pairwise disjoint nonempty open sets. $\blacksquare$

So the square is not separable, since
[separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md).
