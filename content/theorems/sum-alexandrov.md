---
name: A disjoint sum is Alexandrov iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_sum_iff
---
## Statement

$X \sqcup Y$ is [Alexandrov](../properties/alexandrov.md) if and only if $X$ and $Y$ are both Alexandrov.

## Proof

Arbitrary intersections of open sets in $X \sqcup Y$ intersect each clopen summand in an intersection of open sets of that summand. $\blacksquare$
