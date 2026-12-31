---
name: Injectively path connected σ-discrete spaces have at most one point
kind: implication
hypotheses: [sigma-discrete, injectively-path-connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.subsingleton_of_injectivelyPathConnected
---
## Statement

Every [injectively path connected](../properties/injectively-path-connected.md)
[σ-discrete](../properties/sigma-discrete.md) space has
[at most one point](../properties/subsingleton.md).

## Proof

The unit interval is [hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md),
so every path in a σ-discrete space has
[countable range](hereditarily-lindelof-to-sigma-discrete-countable-range.md).
Since $[0,1]$ is uncountable, no such path is injective. Thus there
cannot be two distinct points to join. $\blacksquare$
