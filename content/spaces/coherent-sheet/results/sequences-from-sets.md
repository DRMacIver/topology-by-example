---
name: Convergent sequences chosen from a sequence of sets
status: lean
lean: TopologyByExample.CoherentSheet.exists_tendsto
order: 5
---
## Statement

Let $x$ be a point and let $S_0,S_1,\dots$ be sets with $x\in\overline{S_n}$ for every $n$. Then there are points $x_n\in S_n$ such that the sequence $(x_n)$ converges to $x$.

## Proof

If $x\in P$, then $x$ is isolated, so $x\in S_n$ for every $n$, and we take $x_n=x$. If $x=e_\alpha$, then $x$ has a [countable neighbourhood base](countable-neighbourhood-bases.md), and hence a decreasing one $U_0\supseteq U_1\supseteq\cdots$. Choose $x_n\in U_n\cap S_n$.

Let $x=\infty$. Let $n$ be an index with $\infty\notin S_n$. The set $S_n\cap P$ has infinite intersection with some $B_\alpha$. Otherwise $V(S_n\cap P)$ would be a neighbourhood of $\infty$ disjoint from $S_n$. Choose $\alpha_n$ such that $S_n\cap B_{\alpha_n}$ is infinite.

A [countable set of countable ordinals is bounded](../../omega-one/results/countable-sets-bounded.md), so there is a countable ordinal $\alpha$ with $\alpha_n\le\alpha$ for all these $n$. The sets $B_{\alpha_n}\setminus B_\alpha$ are [finite](sets-in-the-sheet.md), so $S_n\cap B_\alpha$ is infinite. Let $z_0,z_1,\dots$ be an enumeration of the countable set $B_\alpha$ without repetitions, and choose $x_n=z_k\in S_n$ with $k\ge n$. For the indices $n$ with $\infty\in S_n$ let $x_n=\infty$.

Let $V(S)$ be a basic neighbourhood of $\infty$. The set $S\cap B_\alpha$ is finite, and so $x_n\in V(S)$ for all large $n$. Hence $x_n\to\infty$. $\blacksquare$
