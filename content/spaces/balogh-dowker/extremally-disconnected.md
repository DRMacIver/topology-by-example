---
value: false
status: lean
lean: TopologyByExample.Balogh.not_extremallyDisconnected
---
There is $a\in I$ such that $\varnothing\notin\mathcal F_a$. For otherwise each $a\in I$ would have a finite set $g(a)$ of subsets of $I$ and a finite set $h(a)\subseteq I$ such that no $b\notin h(a)$ satisfies $b\in d(S)\Leftrightarrow a\in S$ for all $S\in g(a)$. This contradicts the [diagonal condition](index.md) for a constant function $f$.

Let $\sigma$ and $A$ be as in the symmetry condition. If $V\in\mathcal F_a$, then $\sigma^{-1}(V)\in\mathcal F_a$. This is true for cofinite sets since $\sigma$ is injective, and the sets $\{b:b\in d(S)\Leftrightarrow a\in S\}$ are invariant under $\sigma$.

All points of height $0$ are isolated, so the disjoint sets $A\times\{0\}$ and $(I\setminus A)\times\{0\}$ are open. We show that $(a,1)$ lies in the closure of both. Let $B$ be one of the sets $A$ and $I\setminus A$, and suppose that an open neighbourhood $W$ of $(a,1)$ does not meet $B\times\{0\}$. Then $\{b:(b,0)\in W\}\in\mathcal F_a$, so $I\setminus B\in\mathcal F_a$. Hence $\sigma^{-1}(I\setminus B)=B$ belongs to $\mathcal F_a$ as well, and $\varnothing\in\mathcal F_a$, a contradiction. So two disjoint open sets have closures that meet, and the space is not [extremally disconnected](../../properties/extremally-disconnected.md). $\blacksquare$
