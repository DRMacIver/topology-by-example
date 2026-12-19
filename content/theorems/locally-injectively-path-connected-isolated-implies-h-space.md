---
name: An isolated point gives an H-space structure in a locally injectively path connected space
kind: implication
hypotheses: [locally-injectively-path-connected, has-isolated-point]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_locallyInjectivelyPathConnected_isolated
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
space with an [isolated point](../properties/has-isolated-point.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

An isolated point $e$ is
[closed by local injective path connectedness](locally-injectively-path-connected-isolated-implies-closed-point.md).

Define $\mu(x,y)=y$ if $x=e$ and $\mu(x,y)=x$ otherwise.
On the two clopen pieces $\{e\}\times X$ and $(X\setminus\{e\})\times X$
this is a coordinate projection, so it is continuous. The point $e$
is a two-sided unit. $\blacksquare$
