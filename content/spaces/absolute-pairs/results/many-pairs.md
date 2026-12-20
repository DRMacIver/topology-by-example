---
name: Every nonempty open set contains infinitely many pairs
order: 1
status: lean
lean: TopologyByExample.AbsolutePairs.many_pairs
---
## Statement

For every nonempty open $U\subseteq X$ and every $N\in\mathbb N$
there is an $n>N$ with $P_n\in U$.

## Proof

By the [description of the $\pi$-base](../countable-pi-weight.md),
$U$ contains $[q^{-1}(N_s)]$ for some cylinder $N_s$ in $K$.
Choose a term of the dense sequence in $N_s$. It recurs as $d_n$
for arbitrarily large $n$, so choose such an $n>N$ at least as
large as the length of $s$. Both $y_{n,0}$ and $y_{n,1}$ begin
with $s$. Hence $P_n\in[q^{-1}(N_s)]\subseteq U$. $\blacksquare$
