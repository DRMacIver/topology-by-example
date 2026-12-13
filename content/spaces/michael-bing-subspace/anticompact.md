---
value: true
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingExampleG.michael_anticompactSpace
---
Suppose $K \subseteq X$ is compact and infinite. The set $P$ of principal points is closed and discrete in $X$ (each principal point $p_r$ is isolated in $P$ by the clopen cylinder determined by $\{r\}$), so $K \cap P$ is finite. Hence $K \setminus P$ is infinite, and we may choose a countably infinite subset $D = \{x_n : n \in \mathbb{N}\} \subseteq K \setminus P$. Each $x_n$ has finite support, so $S = \bigcup_{n \in \mathbb{N}} \operatorname{supp}(x_n)$ is countable. For every $r \in \mathbb{R}$, there is a subset $q \subseteq \mathbb{R}$ with $r \in q$ and $q \notin S$, and the open cylinder $\{y \in X : q \in \operatorname{supp}(y)\}$ is a neighbourhood of $p_r$ disjoint from $D$. Since every point outside $P$ is isolated, $D$ is closed and discrete in $X$, contradicting the compactness of $K$. Thus every compact subset of $X$ is finite. $\blacksquare$
