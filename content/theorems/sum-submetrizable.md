---
name: A disjoint sum is submetrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: submetrizable
status: lean
lean: TopologyByExample.SampleTrivialResolutions.sum_submetrizableSpace_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [submetrizable](../properties/submetrizable.md) if and only if both $X$ and $Y$ are submetrizable.

## Proof

Coarser metrizable topologies on $X$ and $Y$ yield a coarser metrizable disjoint-union topology on $X \sqcup Y$; conversely, a coarser metrizable topology on $X \sqcup Y$ restricts to coarser metrizable topologies on both summands. $\blacksquare$
