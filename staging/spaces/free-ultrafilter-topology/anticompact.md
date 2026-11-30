---
value: true
status: lean
lean: TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
---
We show that every compact set $K \subseteq X$ is finite. Suppose that $K$ is
infinite. Then $K$ is the union of two disjoint infinite sets (list $K$ in
increasing order and take the terms of even and of odd index). They cannot
both belong to $F$, since their intersection is empty; let $B$ be one of them
that does not. Then $\mathbb{N} \setminus B \in F$.

For $b \in B$ the set $U_b = (\mathbb{N} \setminus B) \cup \{b\}$ contains
$\mathbb{N} \setminus B$, so it is in $F$ and is open. The sets $U_b$, $b \in B$,
cover $X$, so they cover $K$. Each of them contains exactly one point of $B$, so
finitely many of them contain only finitely many points of $B$, and do not cover
the infinite set $B \subseteq K$. So $K$ is not compact, a contradiction.
$\blacksquare$

The argument uses only that $F$ is an ultrafilter, not that it is free.
