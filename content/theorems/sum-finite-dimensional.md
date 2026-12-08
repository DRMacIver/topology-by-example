---
name: A disjoint sum is finite-dimensional iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.sum_finiteDimensional_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [finite-dimensional](../properties/finite-dimensional.md) if and only if both $X$ and $Y$ are finite-dimensional.

## Proof

The covering dimension of a disjoint union of two clopen summands is the maximum of the covering dimensions of the summands. $\blacksquare$
