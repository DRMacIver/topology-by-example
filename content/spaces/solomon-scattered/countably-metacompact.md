---
value: false
status: lean
lean: TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
---
Put $J=(1/4,1/2)$ and enumerate the rationals without repetition. Let $F_n$
contain every middle fibre at a coordinate in $J$ whose rational index is at
least $n$. The sets $F_n$ are closed: they lie in the middle layer below $1/2$.
They decrease and have empty intersection.

Every open set containing $F_n$ has an isolated trace whose ordinary interior
is dense in $J$. Indeed, the remaining rational coordinates are dense in $J$,
and the [full-fibre neighbourhood property](results/middle-fibre-traces.md)
puts each of them in the closure of that interior. The usual interval $J$ is
Baire, so the [dense-interior obstruction](../../theorems/baire-dense-interior-metacompactness.md)
applies to the set-theoretic inclusion of $J$ in the isolated layer. The space
is not countably metacompact. $\blacksquare$
