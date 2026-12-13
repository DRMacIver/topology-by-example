---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_sequentialSpace
---
Consider $S = \{\infty\} \cup (\mathbb{N} \setminus \{0\})$. Since every open neighbourhood of $0$ meets $\mathbb{N}$ in an infinite set, $0 \in \overline{S} \setminus S$, so $S$ is not closed. However, $S$ is sequentially closed: suppose a sequence $(u_n)$ in $S$ converges to $x \notin S$. Then $x$ cannot lie in layers $m \ge 1$ (which have open neighbourhoods disjoint from $S$), so $x = 0$ or $x = \ell_{0, c}$. In either case $(u_n)$ is eventually in $\mathbb{N} \setminus \{0\}$ and takes infinitely many values (since singletons are closed). Splitting its range yields a set $A \in \mathcal{U}$ missing infinitely many terms of $(u_n)$, giving an open neighbourhood of $x$ that $(u_n)$ leaves infinitely often, a contradiction. Hence $X$ is not sequential. $\blacksquare$
