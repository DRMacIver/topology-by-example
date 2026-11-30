---
value: true
status: lean
lean: TopologyByExample.DivisorTopology.scatteredSpace
---
Order $X$ by divisibility: $m \preceq n$ if $m \mid n$. This is a partial order. Every nonempty
subset $S$ of $X$ has a minimal element for it: the least element of $S$ in the usual order, since
a divisor of $n$ other than $n$ is smaller than $n$. For $n \in X$ the set
$\{m : m \preceq n\}$ is $U_n$, which is open. So $X$ is scattered, by the theorem that
[a space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered](../../theorems/well-founded-order-closed-rays-open-scattered.md).
$\blacksquare$

Concretely, a divisibility-minimal element of a nonempty set $S$ is isolated in $S$. The points
isolated in $X$ itself are [exactly the primes](results/isolated-points.md).
