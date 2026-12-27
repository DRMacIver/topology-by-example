---
name: 'Every choice of tails has a meeting pair'
order: 7
status: lean
lean: TopologyByExample.SplitSequences.Data.contact
---
## Statement

Fix a sequence of distinct rows $x_i$. Choose one row tail
at each $p_{x_i}$ and one direction tail at every limit.
Some chosen row tail meets a chosen direction tail.

## Proof

Let the chosen row cutoffs be $f(i)$. Put
$$
 d=\{(x_i,f(i)+i):i\in\mathbb N\}.
$$
This is a direction, since a pair below level $k$ requires
$i<k$. If $k$ is the chosen cutoff at $z_d$, take $i=k$.
The nonempty patch in cell $(x_i,f(i)+i)$ lies in both tails. $\blacksquare$
