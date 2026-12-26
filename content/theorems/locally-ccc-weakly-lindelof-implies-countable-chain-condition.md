---
name: "The local countable chain condition in weakly Lindelöf spaces"
kind: implication
hypotheses: [locally-ccc, weakly-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.LocallyCCCSpace.ccc
---
## Statement

If $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md) and is [weakly Lindelöf](../properties/weakly-lindelof.md), then $X$ [satisfies the countable chain condition](../properties/countable-chain-condition.md).

## Proof

The weak Lindelöf degree is $\aleph_0$. By the [bound for cellularity](locally-ccc-cellularity.md),
each pairwise disjoint family of nonempty open sets is countable. $\blacksquare$
