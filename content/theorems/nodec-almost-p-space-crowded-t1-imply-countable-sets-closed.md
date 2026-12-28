---
name: Countable sets in crowded nodec T₁ almost P-spaces
kind: implication
hypotheses: [nodec, almost-p-space, ~has-isolated-point, t1]
conclusion: countable-sets-closed
status: lean
lean: TopologyByExample.NodecSpace.countableSetsClosed_of_almostP
---
## Statement

In a [nodec](../properties/nodec.md) [T₁](../properties/t1.md)
[almost P-space](../properties/almost-p-space.md) without
[isolated points](../properties/has-isolated-point.md),
[every countable set is closed](../properties/countable-sets-closed.md).

## Proof

Let $A$ be countable. The space is [Baire](nodec-almost-p-space-imply-baire.md).
Since the complement of each singleton is open and dense, $X\setminus A$
is a dense $G_\delta$ set.

Its interior is dense as well. Indeed, each nonempty open set meets
$X\setminus A$ in a nonempty $G_\delta$, which contains a nonempty
open set. Thus $X\setminus\overline A$ is dense, so $A$ is nowhere
dense and therefore closed. $\blacksquare$
