---
name: The Scott topology is locally path connected
kind: implication
hypotheses: [scott]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.ScottTopologySpace.locallyPathConnected
---
## Statement

Every space with the [Scott topology](../properties/scott.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $C$ be a path component of an open set $U$. Two comparable points in
$U$ are joined there by a path. Indeed, if $a\le b$ in the specialisation
preorder, take the path equal to $a$ at $0$ and to $b$ everywhere else.
It is continuous since every open set containing $a$ contains $b$.

Thus $C$ is an upper set. If a nonempty directed set has a supremum in $C$,
it meets $U$ by Scott openness. Any such point of intersection is below the
supremum, so belongs to $C$. Therefore $C$ is Scott-open. $\blacksquare$
