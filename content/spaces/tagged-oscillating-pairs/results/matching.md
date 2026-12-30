---
name: An uncountable closed discrete matching
order: 1
status: lean
lean: TopologyByExample.SplitRows.matching
---
## Statement

Write $t_{\beta,b}=(r_{\beta,b},b)$. Then
$$
M=\{(t_{\beta,0},t_{\beta,1}):\beta<\omega_1\}
$$
is an uncountable closed discrete subset of $T^2$.

## Proof

Take $(t_{i,b},t_{j,c})$ in the square. In both factors fix the
side and the entry in column $\alpha=\max\{i,j\}$. For this
neighbourhood to meet $M$ we need $b=0$ and $c=1$.
The two prescribed entries are then distinct.

A pair matched at $\beta>\alpha$ has equal entries in that column,
so it cannot lie in the neighbourhood. A match at $\beta\le\alpha$
can lie there only if $i=\beta=j$, since the column labels are
injective up to $\alpha$. Thus this neighbourhood meets $M$ in
at most the point we started with. There is one distinct match
for each countable ordinal. $\blacksquare$
