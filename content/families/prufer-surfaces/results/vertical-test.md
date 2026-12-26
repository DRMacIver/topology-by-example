---
name: 'A vertical test for separation'
order: 12
status: lean
lean: TopologyByExample.Pruefer.isGδ_of_vertical
---
## Statement

Let $S\subseteq A$. If $\{[a,0]:a\in S\}$ and
$\{[a,0]:a\in A\setminus S\}$ have disjoint open neighbourhoods in
$P_A$, then $S$ is a $G_\delta$ in $A$.

## Proof

Let $U,V$ be such neighbourhoods in that order. For $a\in A$ put
$p_n(a)=(a,1/(n+1))$. This is continuous in $a$ for each $n$ and
converges to $[a,0]$ as $n\to\infty$. Hence $p_n(a)$ eventually
lies in $U$ if $a\in S$, and eventually lies in $V$ otherwise. Thus
$$
S=\bigcap_k\bigcup_{n\ge k}p_n^{-1}(U),
$$
a countable intersection of relatively open sets. $\blacksquare$
