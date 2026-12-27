---
name: "Disjoint open families in almost hereditarily Lindelöf spaces"
kind: implication
hypotheses: [almost-hereditarily-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.ccc
---
## Statement

Every [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal U$ be a disjoint family of nonempty open sets. Each
member misses the closures of all the others. Thus the countable
subfamily whose closures cover the union must include every member. $\blacksquare$
