---
name: "The local countable chain condition with a σ-locally finite base"
kind: implication
hypotheses: [locally-ccc, sigma-locally-finite-base]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCCCSpace.of_sigmaLocallyFiniteBase
---
## Statement

If $X$ has a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
and satisfies the [local countable chain condition](../properties/locally-ccc.md),
then $X$ is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take the interior of a neighbourhood satisfying the countable
chain condition. It inherits the countable chain condition by openness.
Intersecting the base with the interior gives a σ-locally finite base
there. Thus the interior is
[second countable](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md). $\blacksquare$
