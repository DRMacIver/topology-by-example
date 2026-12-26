---
name: Nodec spaces with a dense set of isolated points are submaximal
kind: implication
hypotheses: [nodec, dense-isolated-points]
conclusion: submaximal
status: lean
lean: TopologyByExample.NodecSpace.submaximal
---
## Statement

Every [nodec space](../properties/nodec.md) with a
[dense set of isolated points](../properties/dense-isolated-points.md) is
[submaximal](../properties/submaximal.md).

## Proof

The isolated points form a dense open set $I$. Every dense set $D$ contains
$I$, since $D$ meets every open singleton. Thus the complement of $D$ is
contained in the closed set $X\setminus I$ of empty interior, so is nowhere
dense. It is therefore closed, which makes $D$ open. $\blacksquare$
