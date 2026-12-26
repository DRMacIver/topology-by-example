---
name: 'Separating compact selections from the tips'
order: 8
status: lean
lean: TopologyByExample.ColumnSequences.Data.separated_iff
---
## Statement

For each $n$ let $D_n$ be a compact subset of $K_n$.
The sets $\bigcup_n D_n$ and $Y$ have disjoint open
neighbourhoods if and only if the avoidance condition holds
for $(D_n)$.

## Proof

*Sufficiency.* Given $U_n$ and $g$ as in the avoidance condition,
the open union $W=\bigcup_n B_n(U_n,g(n))$ contains every $D_n$.
It is closed as well. Each tip has a tail missing $W$ by avoidance,
and each point of $K_n\setminus U_n$ has a band over that open
complement missing $W$. Remaining points outside $W$ are isolated.
Thus $W$ and its complement give the desired neighbourhoods.

*Necessity.* Let $W,V$ be disjoint open sets containing $\bigcup_n D_n$
and $Y$, respectively. In each column, cover $D_n$ by finitely many
bands contained in $W$ over clopen sets. This is possible by
[compactness and the clopen basis](columns.md). Their clopen sets
have a clopen union $U_n$. Using a common upper bound $g(n)$ on
the finitely many cutoffs gives $B_n(U_n,g(n))\subseteq W$.
Each sequence eventually lies in $V$ and hence misses those bands. $\blacksquare$
