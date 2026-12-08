---
name: A disjoint sum is nowhere locally compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: nowhere-locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.sum_nowhereLocallyCompact_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) if and only if both $X$ and $Y$ are nowhere locally compact.

## Proof

Because $X$ and $Y$ are clopen in $X \sqcup Y$, a point has a compact neighbourhood in $X \sqcup Y$ if and only if it has one in its own summand. $\blacksquare$
