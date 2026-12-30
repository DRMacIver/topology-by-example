---
name: The space splits into dense star-compact subspaces with the same compactification
status: lean
lean: TopologyByExample.StarUltrafilters.example_partition
order: 30
---
## Statement

There is a partition of $X$ into $2^\lambda$ dense
[star-compact](../../../properties/star-compact.md) subspaces $D$. For each
of them there is a homeomorphism from the
[Stone–Čech compactification](../../../glossary/stone-cech-compactification.md)
$\beta D$ onto $K\times 2^J$ whose composite with the canonical map
$D\to\beta D$ is the restriction of $q\mapsto\lim_q g$.

## Proof

Apply the [partition theorem](../../../theorems/good-ultrafilter-star-partition.md)
with $\kappa=\aleph_1$ and the Fort target of size $\aleph_1$. $\blacksquare$
