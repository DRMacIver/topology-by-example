---
value: true
status: lean
lean: TopologyByExample.BucketHandle.Tower.TowerRefinement.anticompactSpace
---
Let $S\subseteq B$ be infinite. We show that $S$ contains an infinite set $N'$ that is a member of all ideals $\mathcal J_x$. By the [basic properties](../../glossary/maximal-codense-ideal.md) of refinements $N'$ is closed and discrete in $Y$, and so $S$ is not compact.

The compact metrizable space $B$ contains a sequence of different points $x_n\in S$ that converges in $B$ to some $y\in B$. The set $\{x_n:n\in\mathbb N\}\cup\{y\}$ is closed and countable, and [every nonempty open subset of $B$ is uncountable](../bucket-handle/results/connected-subsets.md). So this set is nowhere dense, and all its subsets are in $\mathcal M$. For $P\subseteq\mathbb N$ let $x(P)=\{x_n:n\in P\}$. If $x(P)\in\mathcal U_i$, then $t_i=y$. For otherwise $t_i$ has a neighbourhood that contains only finitely many of the points $x_n$, and $\mathcal U_i$ contains a finite set, which contradicts (1) of the [description of the space](index.md). As the points $t_i$ are different, there is at most one $i\in I$ for which $\mathcal U_i$ contains a set $x(P)$. Let $P$ be the set of all even numbers. An ultrafilter does not contain both of the disjoint sets $x(P)$ and $x(\mathbb N\setminus P)$. So one of them is in none of the ultrafilters $\mathcal U_i$, and we take it as $N'$. $\blacksquare$
