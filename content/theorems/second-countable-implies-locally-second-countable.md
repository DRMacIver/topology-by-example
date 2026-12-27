---
name: "Second countability implies local second countability"
kind: implication
hypotheses: [second-countable]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_global
---
## Statement

If $X$ is [second countable](../properties/second-countable.md), then $X$ is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
