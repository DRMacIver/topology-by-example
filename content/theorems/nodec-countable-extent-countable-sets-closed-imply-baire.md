---
name: Nodec spaces of countable extent with all countable sets closed are Baire
kind: implication
hypotheses: [countable-sets-closed, nodec, countable-extent]
conclusion: baire
status: lean
lean: TopologyByExample.NodecSpace.baire_of_countableExtent
---
## Statement

Every [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) in which
[countable sets are closed](../properties/countable-sets-closed.md)
is [Baire](../properties/baire.md).

## Proof

Every nowhere dense set is closed and discrete, since all its subsets
are nowhere dense and hence closed. Countable extent makes it countable,
so every meagre set $M$ is countable. If $x$ lies in the interior of
$M$, then $M\setminus\{x\}$ is countable and hence closed, making $x$
isolated. No nowhere dense set contains an isolated point, so this is
impossible. Thus every meagre set has empty interior. $\blacksquare$
