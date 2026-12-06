---
value: false
status: lean
lean: TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
---
Suppose $(g_n)$ is an injective sequence in $X$ converging to a limit $y \in X$. Discarding at most one term, each $g_n$ has a unique preimage $r_n \in R \setminus \{p, q\}$. If $y \ne [p]$, then $(r_n)$ converges in $R$ to the unique preimage of $y$, contradicting that $R$ has no nontrivial convergent sequences. If $y = [p] = [q]$, choose disjoint open neighbourhoods $U$ of $p$ and $V$ of $q$ in $R$; then at least one of $U$ or $V$ (or their closures) captures infinitely many terms of $(r_n)$, yielding an injective subsequence converging in $R$ to either $p$ or $q$, again a contradiction. $\blacksquare$
