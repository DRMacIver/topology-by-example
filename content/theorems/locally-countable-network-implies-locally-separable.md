---
name: "Local countable networks give local separability"
kind: implication
hypotheses: [locally-countable-network]
conclusion: locally-separable
status: lean
lean: TopologyByExample.LocallyCountableNetwork.separable
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md), then $X$ is [locally separable](../properties/locally-separable.md).

## Proof

In each of the chosen neighbourhoods take one point of every nonempty
network member. The resulting countable set is dense there, since every
nonempty relatively open set contains a nonempty network member. $\blacksquare$
