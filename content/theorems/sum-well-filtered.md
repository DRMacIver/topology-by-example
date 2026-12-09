---
name: A disjoint sum is well-filtered iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [well-filtered](../properties/well-filtered.md) if and only if $X$ and $Y$ are both well-filtered.

## Proof

A subset of $X \sqcup Y$ is compact and saturated if and only if its intersections with the clopen summands $X$ and $Y$ are compact and saturated; filtered intersections therefore split across the two summands. $\blacksquare$
