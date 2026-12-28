---
name: 'Ordinal $\Delta$-spaces are countable'
kind: implication
hypotheses: [ordinal-space, delta-set-space]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_of_deltaSet
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) that is a
[$\Delta$-space](../properties/delta-set-space.md) is
[countable](../properties/countable.md).

## Proof

An uncountable well-order contains an initial segment of order type
$\omega_1$. This segment has its order topology as a subspace, and
$\omega_1$ [fails the $\Delta$ property](../spaces/omega-one/delta-set-space.md).
The property passes to subspaces by restricting the open expansions
of a decreasing sequence. $\blacksquare$
