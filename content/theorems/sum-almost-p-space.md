---
name: 'The almost P property in disjoint sums'
kind: transfer
operator: sum
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.AlmostPSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is an
[almost P-space](../properties/almost-p-space.md) if and only if both
summands are almost P-spaces.

## Proof

Use [open heredity](open-subspace-almost-p-space.md) in one direction.
Conversely a nonempty $G_\delta$ set meets at least one summand in a
nonempty $G_\delta$ set. A nonempty relatively open subset of that
trace is open in the sum. $\blacksquare$
