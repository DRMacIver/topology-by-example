---
value: false
status: lean
lean: TopologyByExample.DescendingLimits.not_strong
---
For each $i\in\mathbb N$ put
$$
U_i=\{p_j:j\le i\}\cup\{x_n:n\ge i\}.
$$
These open sets cover the space, so
$R=\bigcup_i(U_i\times U_i)$ is a neighbourhood of the diagonal.
It misses every pair $(p_{n+1},x_n)$, since membership would
require $n+1\le i\le n$ for some $i$.

Let $S$ be any [neighbourhood of the diagonal](../../properties/strongly-collectionwise-normal.md).
It contains the square of an open neighbourhood of $p_0$, so
$(p_0,x_n)\in S$ for all sufficiently large $n$. It also contains
$(p_{n+1},p_0)$ for each $n$, since every open neighbourhood of
$p_{n+1}$ contains $p_0$. Hence $S\circ S$ contains
$(p_{n+1},x_n)$ for all sufficiently large $n$, and cannot be
contained in $R$. $\blacksquare$
