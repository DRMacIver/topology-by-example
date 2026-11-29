---
value: false
status: lean
lean: TopologyByExample.LexicographicSquare.not_countableChainCondition
---
## Proof

For $x \in I$ let $V_x = \{x\} \times (0, 1)$. The points strictly between
$(x, 0)$ and $(x, 1)$ are exactly the $(x, t)$ with $0 < t < 1$, so $V_x$ is the
open interval $((x, 0), (x, 1))$ and is open. The sets $V_x$, $x \in I$, are
nonempty and pairwise disjoint, and there are uncountably many of them.
Hence the countable chain condition fails. $\blacksquare$

Since
[separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md),
the square is not separable.
