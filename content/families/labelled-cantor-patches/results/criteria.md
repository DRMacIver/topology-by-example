---
name: 'Two tests on the label space'
order: 22
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.Carrier.criteria
---
## Statement

For a rich system the following two criteria hold.

1. The carrier is submetrizable exactly when its diagonal is a zero
   set, and exactly when $Y$ is submetrizable.
2. Countable paracompactness, normality and ultranormality of the
   carrier are each equivalent to regularity of $Y$.

## Proof

*The diagonal test.* Combine [reflection](reflection.md) with the
[zero-set criterion](../../../theorems/square-extent-diagonal-equivalence.md)
using [countable extent of the square](square.md).

*Regular labels suffice.* For two disjoint closed subsets of $K$
take their complements in $X$ and a [countable clopen refinement](refinements.md).
Subtract the earlier members in an enumeration to get a partition
by clopen sets. The union of the pieces meeting the first closed
set is clopen and misses the second. Restrict to $K$ to get
ultranormality.

*Regular labels are necessary.* Ultranormality gives
[normality](../../../theorems/ultranormal-implies-normal.md).
The carrier is [countably metacompact](../values/countably-metacompact.md),
so normality yields [countable paracompactness](../../../theorems/normal-countably-metacompact-implies-countably-paracompact.md).
This forces [regularity of the labels](forcing-regularity.md). $\blacksquare$
