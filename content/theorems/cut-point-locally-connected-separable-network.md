---
name: A countable network for separable locally connected cut-point spaces
kind: implication
hypotheses: [cut-point-space, locally-connected, separable]
conclusion: countable-network
status: lean
lean: TopologyByExample.CutPointSpace.countableNetwork_of_separable
---
## Statement

Every [separable](../properties/separable.md),
[locally connected](../properties/locally-connected.md)
[cut-point space](../properties/cut-point-space.md) has a
[countable network](../properties/countable-network.md).

## Proof

Choose a countable dense set $D$. The
[network indexed by pairs](cut-point-network-dense-pairs.md) from
$D$ is countable, since $D\times D$ is countable. $\blacksquare$
