---
property: sequentially-compact
value: true
status: lean
lean: TopologyByExample.FortSpaces.seqCompactSpace
---
Let $(x_n)$ be a sequence in the space. If some point $p$ occurs as $x_n$ for
infinitely many $n$, those terms form a constant subsequence, which converges to $p$.
Otherwise every point occurs only finitely often, so we can choose indices
$n_0 < n_1 < \cdots$ such that each $x_{n_k}$ differs from all the earlier terms
$x_{n_0}, \dots, x_{n_{k-1}}$. The subsequence $(x_{n_k})$ is injective, so it converges
to $\infty$, by the result that
[every injective sequence converges to $\infty$](../results/injective-sequences-converge.md).
$\blacksquare$
