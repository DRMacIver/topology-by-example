---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.manyChainsTop_frechetUrysohnSpace
---
## Proof

Let $S \subseteq X$ and $x \in \overline{S}$. If some $y \in S$ satisfies $x \le y$ in the specialisation order, then the constant sequence $(y)$ converges to $x$. Otherwise, $S$ cannot have a finite upper bound on every chain, for if $B_m$ bounded $\{k : (m, k) \in S\}$ on every chain $m$, then $\{\top\} \cup \uparrow x \cup \{(m, k) : k > B_m\}$ would be an open neighbourhood of $x$ disjoint from $S$. Hence some chain $m$ contains infinitely many points $(m, k_n) \in S$ with $k_n \to \infty$, and the sequence $((m, k_n))$ converges to $\top$ and therefore also to $x$. Thus the space is Fr\'echet--Urysohn. $\blacksquare$
