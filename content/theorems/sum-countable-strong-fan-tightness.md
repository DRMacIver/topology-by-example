---
name: A disjoint sum has countable strong fan tightness exactly when both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if both $X$ and $Y$ do.

## Proof

The property [passes to subspaces](fan-tightness-hereditary.md),
so it passes to both summands. Conversely, for a common closure
point $x$ of sets $A_n$ let $Z$ be the summand containing $x$.
Since $Z$ is open, $x$ belongs to the closure in $Z$ of each
$A_n\cap Z$. The selections made there work in the sum. $\blacksquare$
