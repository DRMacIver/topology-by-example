---
name: "Normal weakly σ-discrete spaces are ultranormal"
kind: implication
hypotheses: [normal, weakly-sigma-discrete]
conclusion: ultranormal
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.ultranormal
---
## Statement

Every [normal](../properties/normal.md) [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space is [ultranormal](../properties/ultranormal.md).

## Proof

Each finite initial union of layers is closed and therefore normal.
Starting with the empty set, each is obtained from its predecessor
by adding a discrete subspace. Induction using the
[discrete complement theorem](ultranormal-closed-discrete-complement.md)
gives ultranormality of each finite initial union. Apply the
[countable closed sum theorem](ultranormal-closed-sum.md). $\blacksquare$
