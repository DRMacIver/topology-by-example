---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_sequentialSpace
---
The set $S = \mathbb{N} \setminus \{0\}$ is not closed because $0 \in \overline{S} \setminus S$. However, $S$ is sequentially closed: if a sequence $(u_n)$ in $S$ converged to $x \notin S$, then $x$ could not lie in the open copy of $\mathbb{Q}$, so $x = 0$ or $x = \operatorname{dup}(q)$. Since singletons are closed, $(u_n)$ takes infinitely many values in $\mathbb{N}$, so there exists $A \in \mathcal{U}$ missing infinitely many terms of $(u_n)$, producing an open neighbourhood of $x$ that $(u_n)$ leaves infinitely often. Contradiction. Thus $X$ is not sequential. $\blacksquare$
