---
name: Combining covers by zero-dimensional subspaces
kind: general
concerns: {properties: [zero-dimensional, second-countable, metrizable]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.combine
---
## Statement

Let $(U_n)_{n\in\mathbb N}$ be an open cover of a second-countable
metric space $X$. Suppose that for each $n$ there is a cover
$(A_{n,j})_{j\in J}$ of $U_n$ by
[zero-dimensional](../properties/zero-dimensional.md) subspaces,
with the same index set $J$ for every $n$. Then $X$ has such a
cover indexed by $J$.

## Proof

Give each point to the first $U_n$ containing it. This partitions
$X$ into sets $B_n=U_n\setminus\bigcup_{i<n}U_i$. Each $B_n$ is a
countable union of closed sets, since the open set $U_n$ has this
property in a metric space and we intersect it with a closed set.

For $j\in J$ put
$$
D_j=\bigcup_n(B_n\cap A_{n,j}).
$$
The $D_j$ cover $X$. Within $D_j$, each $B_n$ cuts out a countable
union of relatively closed sets, all lying in $A_{n,j}$ because the
$B_n$ are disjoint. These closed subspaces are zero-dimensional by
restriction of clopen bases. Hence $D_j$ is zero-dimensional by the
[countable closed sum theorem](zero-dimensional-countable-closed-sum.md).
$\blacksquare$
