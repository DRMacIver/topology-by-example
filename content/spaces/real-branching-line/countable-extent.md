---
value: false
status: lean
lean: TopologyByExample.RealBranchingLine.not_countableExtent
---
Consider the set $S = \{c_i(0) : i \in \mathbb{R}\}$. Because the points $c_i(0)$ are pairwise distinct, $S$ is uncountable. We show that no point $x = c_i(t) \in X$ is an accumulation point of $S$:
- If $t = 0$, the open branch $c_i(\mathbb{R})$ meets $S$ only at $c_i(0)$: if $c_j(0) = c_i(r)$, applying $p$ yields $r = 0$, so $c_j(0) = c_i(0)$.
- If $t \neq 0$, the open set $p^{-1}(\mathbb{R} \setminus \{0\})$ contains $x$ and is disjoint from $S$.

Thus $S$ is an uncountable subset with no accumulation point (hence closed and discrete), so $X$ does not have countable extent. $\blacksquare$
