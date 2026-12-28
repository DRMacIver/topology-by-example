---
name: 'Almost P nodec spaces are Baire'
kind: implication
hypotheses: [nodec, almost-p-space]
conclusion: baire
status: lean
lean: TopologyByExample.NodecSpace.baire_of_almostP
---
## Statement

Every [nodec](../properties/nodec.md)
[almost P-space](../properties/almost-p-space.md) is
[Baire](../properties/baire.md).

## Proof

By the [local Baire criterion](baire-of-open-second-category.md),
it suffices to exclude a nonempty open subspace $U$ meagre in itself.
Such a subspace is [nodec](subspace-nodec.md) and
[almost P](open-subspace-almost-p-space.md).
It has [$G_\delta$ points](meagre-nodec-imply-gdelta-points.md),
so is [discrete](almost-p-space-gdelta-points-imply-discrete.md).
Only the empty set is nowhere dense in a discrete space,
contradicting meagreness of $U$. $\blacksquare$
