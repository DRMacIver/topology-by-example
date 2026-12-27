---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.not_compact_open
lean_proof: 'TopologyByExample.RankedSupports.Mixed.not_compact_open k'
---
Write the space as [a product](../results/rationals.md)
$\mathbb Q\times Z$. Sending $f$ to $f\times\mathrm{id}_Z$
embeds the homeomorphism group of $\mathbb Q$ as a subgroup
with its compact-open topology. Indeed, for continuity use
compactness to cover a tested compact set by finitely many
rectangles whose images satisfy the given open restriction.
The compact set admits a finite closed refinement of this
cover, and projecting its pieces supplies compact tests on
$\mathbb Q$. For the inverse, restrict to one copy of
$\mathbb Q$ and project. The group operations would therefore
be continuous on the [rational line](../../../spaces/rationals/compact-open-homeo-group.md),
a contradiction. $\blacksquare$
