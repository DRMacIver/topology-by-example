---
name: Each layer is a shore set
status: lean
lean: TopologyByExample.FoldedFan.shore_layer
---
## Statement

Each of $L_1,L_3$ is a [shore set](../../../theorems/shore-set-open-test.md)
in $F$.

## Proof

Fix the height $i$. On every spoke folded at $i$ take the images of
$[0,i-r]$ and $[i+r,4]$. They meet at the identified ends and their
union is compact, connected, contains $o$ and misses $L_i$.

These sets have dense union. Indeed, approximate any address by
agreeing on a longer and longer initial segment, then inserting a
digit opposite to the desired tail and following it by that constant
tail. The radii tend to zero. Any given height can be retained or,
if inside a fold, moved to its nearer end, with error tending to zero.
Continuity of $q$ gives the required approximation. Apply the
[dense union criterion](../../../theorems/dense-subcontinua-shore.md).
$\blacksquare$
