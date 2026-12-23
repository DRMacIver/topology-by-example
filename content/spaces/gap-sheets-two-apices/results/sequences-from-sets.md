---
name: Convergent sequences chosen from a sequence of sets
status: lean
lean: TopologyByExample.GapSheets.exists_tendsto
order: 3
---
## Statement

Let $x$ be a point and let $S_0,S_1,\dots$ be sets with $x\in\overline{S_n}$ for every $n$. Then there are points $x_n\in S_n$ such that the sequence $(x_n)$ converges to $x$.

## Proof

If $x$ is isolated, then $x\in S_n$ for every $n$, and we take $x_n=x$.

*Case $x=e_\alpha$ with $\alpha>0$.* There are countably many ordinals $\beta<\alpha$ and countably many finite sets of isolated points. So $x$ has a countable neighbourhood base, and hence a decreasing one $U_0\supseteq U_1\supseteq\cdots$. Choose $x_n\in U_n\cap S_n$.

*Case $x=\infty_l$.* Let $n$ be an index with $\infty_l\notin S_n$, and let $T_n=\{m\in\mathbb N:(m,l)\in S_n\}$. The set $T_n$ has infinite intersection with some $B_\alpha$. Otherwise $V_l(T_n)$ would be a neighbourhood of $\infty_l$ disjoint from $S_n$. Choose $\alpha_n$ such that $T_n\cap B_{\alpha_n}$ is infinite.

A [countable set of countable ordinals is bounded](../../omega-one/results/countable-sets-bounded.md), so there is a countable ordinal $\alpha$ with $\alpha_n\le\alpha$ for all these $n$. The sets $B_{\alpha_n}\setminus B_\alpha$ are finite, so $T_n\cap B_\alpha$ is infinite. Choose $m_n\in T_n\cap B_\alpha$ with $m_n\ge n$, and let $x_n=(m_n,l)$. For the indices $n$ with $\infty_l\in S_n$ let $x_n=\infty_l$.

Let $V_l(S)$ be a basic neighbourhood of $\infty_l$. The set $S\cap B_\alpha$ is finite. If $n$ is larger than all its elements, then $m_n\notin S$, and so $x_n\in V_l(S)$. Hence $x_n\to\infty_l$. $\blacksquare$
