---
name: Punctiform spaces are totally path disconnected
kind: implication
hypotheses:
- punctiform
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
---
## Statement

Every [punctiform](../properties/punctiform.md) space is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of any continuous path $\gamma : [0, 1] \to X$ is compact and connected, hence has at most one point, so $\gamma(0) = \gamma(1)$. $\blacksquare$
