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

Choose a compatible metric on $X$. There is a
[countable cover by sets all of whose subsets are closed](scattered-metric-closed-discrete-cover.md).
Because $X$ is metrizable, it is normal and T₁, so singletons are closed. For
any point $x \in X$ and any open neighbourhood $W$ of $x$,
[clopen separation](closed-discrete-cover-clopen-separation.md) of $\{x\}$ and
$X \setminus W$ supplies a clopen set $U$ with $x \in U \subseteq W$. Hence
$X$ has a base of clopen sets, so it is zero-dimensional. $\blacksquare$
