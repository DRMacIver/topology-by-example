---
name: Countable-dimensional P-spaces of countable spread have countable networks
kind: implication
hypotheses: [countable-dimensional, countable-spread, p-space]
conclusion: countable-network
status: lean
lean: TopologyByExample.countableNetwork_of_pSpace_countableSpread_countableDimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[P-space](../properties/p-space.md) of
[countable spread](../properties/countable-spread.md)
has a [countable network](../properties/countable-network.md).

## Proof

Cover the space by countably many zero-dimensional subspaces. Each
piece is R₁ since a clopen set separates any two distinguishable
points. Each also inherits the P-space property and countable spread.
In particular it is ccc, since choosing one point from each of a
disjoint family of nonempty open sets gives a discrete subspace.

Thus each piece is [Alexandrov](r1-ccc-p-space-implies-alexandrov.md)
and has a [countable network](r0-alexandrov-ccc-implies-countable-network.md).
Together these networks form a countable network for the whole space.
Indeed, given a point and an open neighbourhood, use the network on a
piece containing the point and the trace of the neighbourhood there.
$\blacksquare$
