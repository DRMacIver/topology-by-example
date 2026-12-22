---
name: An isolated point forces common chart dimension zero
kind: implication
hypotheses: [locally-n-euclidean-half-space, has-isolated-point]
conclusion: discrete
status: lean
lean: TopologyByExample.LocalModels.discrete_of_isolated
---
## Statement

A space which is [locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md)
and has an [isolated point](../properties/has-isolated-point.md) is
[discrete](../properties/discrete.md).

## Proof

A chart about the isolated point carries its singleton to an
open singleton in the model. For $n>0$, projection onto the last
coordinate is open and would give an open singleton in $[0,\infty)$,
which is impossible. Thus $n=0$. Every chart domain is then a
singleton, so every point is isolated. $\blacksquare$
