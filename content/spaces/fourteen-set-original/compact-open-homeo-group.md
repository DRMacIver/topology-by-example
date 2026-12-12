---
value: false
status: lean
lean: TopologyByExample.HomeoGroups.original_not_compactOpenHomeoGroup
---
## Proof

Choose irrational numbers $7<a<b<8$. Since neither endpoint belongs to $A$,
the set $A \cap (a,b) = \mathbb{Q} \cap (a,b)$ is clopen in $A$. It is a
countable dense linear order without endpoints, so it is order-isomorphic to
$\mathbb{Q}$. Its order topology agrees with its subspace topology by
density in $(a,b)$, making this isomorphism a homeomorphism.

The compact-open group property [passes to clopen subspaces](../../theorems/clopen-subspace-compact-open-homeo-group.md)
but [fails for the rationals](../rationals/compact-open-homeo-group.md).
Thus it fails for $A$. $\blacksquare$
