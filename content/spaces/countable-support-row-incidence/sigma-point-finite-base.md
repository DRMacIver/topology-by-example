---
value: false
status: lean
lean: TopologyByExample.RowIncidence.Bounded.not_sigmaPointFiniteBase
---
Suppose a base is the union of point-finite families $\mathcal B_k$.
For each $i$ take $U_i\in\mathcal B_{k(i)}$ with
$$
d_i\in U_i\subseteq B(i,\varnothing).
$$
Choose $n(i)$ so that $B(i,\{0,\ldots,n(i)\})\subseteq U_i$.
The $U_i$ are distinct, since each contains just one foot.

The set of rows is uncountable, so there is a countably infinite
set $C$ of rows on which both indices are constant, say $k$ and $n$.
Then $C\times\{0,\ldots,n\}$ is a test. It meets only countably many
rows and has no entries beyond column $n$. It belongs to $U_i$ for
every $i\in C$, contradicting point-finiteness of $\mathcal B_k$.
$\blacksquare$
