---
property: meta-lindelof
value: false
when: [continuum]
status: lean
lean: TopologyByExample.PowerRows.not_metaLindelof
lean_proof: "TopologyByExample.PowerRows.not_metaLindelof m A h_continuum"
---
As in the [distance code construction](closed-discrete-continuum.md),
take a closed copy of $\mathbb N^{[0,1]}$ in the product. A
point-countable open refinement property passes to a closed subspace.
Extend an open cover to the whole space by taking open representatives
and adding the complement of the subspace. Intersecting a
point-countable refinement with the subspace gives one there.

The copy is [separable](../../../spaces/naturals-continuum-power/separable.md).
If it were meta-Lindelöf it would therefore be
[Lindelöf](../../../theorems/meta-lindelof-separable-implies-lindelof.md).
Its closed discrete set of size $\mathfrak c$ rules this out. $\blacksquare$
