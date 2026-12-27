---
name: "The countable chain condition implies the local countable chain condition"
kind: implication
hypotheses: [countable-chain-condition]
conclusion: locally-ccc
status: lean
lean: TopologyByExample.LocallyCCCSpace.of_global
---
## Statement

If $X$ [satisfies the countable chain condition](../properties/countable-chain-condition.md), then $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
