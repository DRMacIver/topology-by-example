---
name: "The local countable chain condition in locally pseudometrizable spaces"
kind: implication
hypotheses: [locally-ccc, locally-pseudometrizable]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCCCSpace.of_locallyPseudoMetrizable
---
## Statement

If $X$ is [locally pseudometrizable](../properties/locally-pseudometrizable.md)
and satisfies the [local countable chain condition](../properties/locally-ccc.md),
then $X$ is [locally second countable](../properties/locally-second-countable.md).

## Proof

At each point take the intersection of the interiors of a
pseudometrizable neighbourhood and a neighbourhood satisfying the countable
chain condition. This is a pseudometrizable open neighbourhood satisfying
the countable chain condition. A pseudometrizable space has a σ-locally
finite base, so this neighbourhood is
[second countable](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md). $\blacksquare$
