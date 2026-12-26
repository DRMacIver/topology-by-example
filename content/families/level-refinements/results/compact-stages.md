---
name: Compact sets increasing to the space
order: 14
when: [bounded-remainder]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.compact_stage
---
## Statement

If $h$ is bounded on $R$, then for each $n$ the set
$$
K_n=R\cup\{p\mid h(p)\le n\}
$$
is compact in $X_h$.

## Proof

The complement of $K_n$ consists of principal ultrafilters and so is
open in $\beta\mathbb N$. Thus $K_n$ is compact in the ordinary topology.
The heights on $K_n$ are bounded, and the
[compactness criterion](../../../theorems/level-ideal-compactness.md)
gives compactness in $X_h$. $\blacksquare$
