---
name: Freedom in a new column
order: 4
status: lean
lean: TopologyByExample.OscillatingPairs.exists_free
---
## Statement

Suppose $x_i$ is a row of index at least $i$ for each $i<\omega_1$.
There is an $i$ such that for any finite set $F$ of columns, any
$\alpha>i$ outside $F$ and any $n\in\mathbb N$, some row $y$ agrees
with $x_i$ on $F$ and has $y(\alpha)=n$.

## Proof

Otherwise take a counterexample $(F_i,\alpha_i,n_i)$ at each $i$.
Let $w_i$ be $x_i$ with the entry in column $\alpha_i$ replaced
by $n_i$. This preserves all columns through $i$. A row $x_i$ of index at most $\gamma$ has $i\le\gamma$, so only countably many $i$ give such rows. Apply the
[pattern theorem](hitting.md) with $F_i\cup\{\alpha_i\}$.
The later row that it supplies contradicts the choice at $i$. $\blacksquare$
