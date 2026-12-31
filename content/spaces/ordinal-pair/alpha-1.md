---
value: true
status: lean
lean: TopologyByExample.OrdinalPair.one
---
At $\infty$ there is no [infinite converging set](sequential.md).
At a countable ordinal $a$ take decreasing neighbourhood bases
$(U_n)$ at $a$ in the order topology and $(V_n)$ at $j(a)$ in
Cantor space. Let $S_n$ be countably infinite sets converging
to $a$. Put
$$
 B_n=U_n\cup j^{-1}[V_n],
 \qquad S=\bigcup_n(S_n\cap B_n).
$$
By the [two-source test](results/patches.md), the set $S$ contains
almost all of every $S_n$. Each open neighbourhood of $a$ contains
some $B_N$ since its ordinal trace is open in both source topologies.
Thus $S$ lies in that neighbourhood except possibly for finitely many
members of the first $N$ rows. This argument also works if only
$f_\infty$ and the label map define the topology. $\blacksquare$
