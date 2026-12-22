---
value: false
status: lean
lean: TopologyByExample.BernsteinLadderTree.not_kMenger
---
For $\alpha<\omega_1$ let $q_\alpha$ be the leaf at the node $(\alpha)$ of length one. Write $\varnothing$ for the empty
sequence.

*Compact sets contain countably many of the points $q_\alpha$.* Let $K$ be compact and $S=\{\alpha:q_\alpha\in K\}$.
Suppose that $S$ is uncountable, and let $t=(0)$. The uncountable closed set $\overline{r(S)}$ contains a point $z\in P_t$.
Choose $\alpha_n\in S$ with $r(\alpha_n)\to z$. The space is [sequential](sequential.md) and
[has unique sequential limits](unique-sequential-limits.md), so $K$ is closed and
[sequentially compact](k-lindelof.md), and we may assume that $(q_{\alpha_n})$ converges to some $x\in X$. If $x$ is isolated, then the
sequence is eventually constant and $z=r(\alpha_n)$ for large $n$, which is impossible as $z\in P_t$. So $x$ is a node.
By the [description of sequences converging to a node](results/convergent-sequences.md), a subsequence of
$(q_{\alpha_n})$ has its terms in sets $[x\beta_n]$, where $r(\beta_n)$ converges to a point of $P_x$. As $q_{\alpha_n}$ is
the leaf at a node of length one, $x=\varnothing$ and $\beta_n=\alpha_n$. So $z\in P_\varnothing\cap P_t$, a contradiction.

*A point of accumulation.* Let $D$ be the set of all $z\in\mathcal C$ such that every neighbourhood of $z$ contains
$r(\alpha)$ for uncountably many $\alpha$. It is closed. As $\mathcal C$ is second countable, only countably many $\alpha$
satisfy $r(\alpha)\notin D$. So $D$ is uncountable, and there is a point $z\in D\cap P_\varnothing$. Let
$W_0\supseteq W_1\supseteq\cdots$ be a neighbourhood base of $z$.

*The covers.* Let $\mathcal U_n$ consist of the open sets $X\setminus\{q_\alpha\}$ with $r(\alpha)\in W_n$. As a compact set
omits some of these uncountably many points $q_\alpha$, the family $\mathcal U_n$ is a $k$-cover.

*No selection.* Let $\mathcal F_n\subseteq\mathcal U_n$ be finite for each $n$. Let $K$ consist of $\varnothing$ and all
points $q_\alpha$ with $X\setminus\{q_\alpha\}\in\mathcal F_n$ for some $n$. Let $U$ be an open set containing
$\varnothing$. The set $S=\{\alpha:[(\alpha)]\not\subseteq U\}$ is small for $\varnothing$, so
$z\notin\overline{r(S)}$, and some $W_N$ misses $r(S)$. If $X\setminus\{q_\alpha\}\in\mathcal F_n$ with $n\ge N$, then
$r(\alpha)\in W_N$ and $q_\alpha\in U$. So $U$ contains all but finitely many points of $K$, and $K$ is compact. No member
of any $\mathcal F_n$ contains $K$. $\blacksquare$
