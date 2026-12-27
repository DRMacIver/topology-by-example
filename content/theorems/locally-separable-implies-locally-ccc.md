---
name: "Local separability implies the local countable chain condition"
kind: implication
hypotheses: [locally-separable]
conclusion: locally-ccc
status: lean
lean: TopologyByExample.LocallySeparableSpace.ccc
---
## Statement

If $X$ is [locally separable](../properties/locally-separable.md), then $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md).

## Proof

In a separable neighbourhood choose a countable dense set. Every
pairwise disjoint family of nonempty relatively open sets is countable,
since distinct members meet that dense set in disjoint nonempty subsets. $\blacksquare$
