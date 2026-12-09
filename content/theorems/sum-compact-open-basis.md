---
name: A disjoint sum is prespectral iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.prespectralSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [prespectral](../properties/compact-open-basis.md) if and only if $X$ and $Y$ are both prespectral.

## Proof

A subset of $X \sqcup Y$ is compact and open if and only if its intersections with $X$ and $Y$ are compact and open, so compact open bases on the summands combine into one on $X \sqcup Y$ and conversely. $\blacksquare$
