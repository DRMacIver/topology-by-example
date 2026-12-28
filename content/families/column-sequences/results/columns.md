---
name: 'The compact columns'
order: 1
status: lean
lean: TopologyByExample.ColumnSequences.Data.columns
---
## Statement

Each $K_n$ is countable, compact, metrizable and zero-dimensional,
and its inclusion is a closed embedding.

## Proof

The convergent sequence $\omega+1$ is countable and compact, with a
clopen basis of isolated singletons and tails containing the limit.
It is metrizable, for example by identifying $m$ with $1/(m+1)$ and
$\infty$ with zero. The same four properties pass to finite products.
Intersecting a band $B_n(U,k)$ with $K_n$ gives $U$, so the inclusion
is an embedding. Its image is closed by compactness and
[Hausdorffness](../values/t2.md). $\blacksquare$
