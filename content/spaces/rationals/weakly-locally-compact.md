---
value: false
status: lean
lean: TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
---
## Proof

A compact neighbourhood of a point would be a compact set with nonempty interior,
since the point lies in its interior. But
[every compact subset of $\mathbb{Q}$ has empty interior](results/compact-sets-have-empty-interior.md),
so no point has a compact neighbourhood. $\blacksquare$

Since [compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
the rationals are not compact. They are countable, hence Lindelöf, since
[countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md),
so they are not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
