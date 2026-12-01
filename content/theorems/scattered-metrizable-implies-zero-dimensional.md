---
name: Scattered metrizable spaces are zero-dimensional
kind: implication
hypotheses: [scattered, metrizable]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace
---
## Statement

Every [scattered](../properties/scattered.md), [metrizable](../properties/metrizable.md)
space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Choose a compatible metric. There is a [countable cover by sets all of whose
subsets are closed](scattered-metric-closed-discrete-cover.md).
The space is normal and singletons are closed. For any point $x$ in an open
set $W$, [clopen separation](closed-discrete-cover-clopen-separation.md) of
$\{x\}$ and $X\setminus W$ supplies a clopen set $U$ with $x\in U\subseteq W$.
These sets form a basis. $\blacksquare$
