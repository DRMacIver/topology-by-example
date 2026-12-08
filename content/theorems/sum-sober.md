---
name: A disjoint sum is sober iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: sober
status: lean
lean: TopologyByExample.soberSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [sober](../properties/sober.md) if and only if $X$ and $Y$ are both sober.

## Proof

Every nonempty irreducible closed subset of $X \sqcup Y$ is connected and hence contained in one of the clopen summands $X$ or $Y$, where closures of points agree with those in the summand. $\blacksquare$
