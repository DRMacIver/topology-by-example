---
name: 'Total countable compactness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [totally countably compact](../properties/totally-countably-compact.md)
if and only if both summands are.

## Proof

*From the summands to the sum.* Infinitely many terms lie in a single
summand. Take a subsequence there contained in a compact set, which remains
compact in the sum.

*From the sum to the summands.* Both summands are
[closed subspaces](totally-countably-compact-proper-preimages.md). $\blacksquare$
