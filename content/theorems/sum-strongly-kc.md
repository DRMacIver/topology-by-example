---
name: 'A sum is strongly KC iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[strongly KC](../properties/strongly-kc.md) if and only if $X$ and $Y$
both are.

## Proof

A countably compact subset of a summand is countably compact in
the sum. If the sum is strongly KC, this subset is therefore closed
in the sum and hence in the summand.

Conversely, suppose both summands are strongly KC. A countably compact
subset of the sum meets the two summands in relatively closed subsets
of itself. These traces are countably compact, hence closed in their
respective summands. Thus their union is closed in the sum. $\blacksquare$
