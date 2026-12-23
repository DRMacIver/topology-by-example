---
value: true
status: lean
lean: instance
---
[The T₀ quotient of a countably paracompact space is countably paracompact](../../theorems/kolmogorov-quotient-countably-paracompact.md), so we show that $S$ is countably paracompact. We use that $Z$ is [regular](../seq-compact-tychonoff-corkscrew/regular.md), T₁ and [sequentially compact](../seq-compact-tychonoff-corkscrew/sequentially-compact.md), and that $a$ has a countable neighbourhood base.

For $k\in\mathbb N$ and $v\in Z^{\mathbb N}$ let $\operatorname{cut}_k(v)\in S$ be the sequence that agrees with $v$ before the index $k$ and equals $a$ from $k$ on. The map $\operatorname{cut}_k:Z^{\mathbb N}\to S$ is continuous, since a neighbourhood $\operatorname{Box}_s(O)$ of $\operatorname{cut}_k(v)$ with $s=s(\operatorname{cut}_k(v))$ contains $\operatorname{cut}_k(v')$ if $v'_i\in O_i$ for $s\le i<k$. Its image $T_k$ consists of the sequences that equal $a$ from the index $k$ on. [The product $Z^{\mathbb N}$ is sequentially compact](../../theorems/countable-power-sequentially-compact.md), so $T_k$ is countably compact.

*Claim. Let $W\subseteq S$ be open with $T_k\subseteq W$. There is an open set $N\supseteq T_k$ with $\overline N\subseteq W$.* We construct open neighbourhoods $Q_k,Q_{k+1},\dots$ of $a$ with $b\notin\overline{Q_i}$ such that for all $j\ge k$

- $(*)$ if $v\in Z^{\mathbb N}$ and $v_i\in\overline{Q_i}$ for $k\le i<j$, then $\operatorname{cut}_j(v)\in W$.

For $j=k$ this holds because $T_k\subseteq W$. Suppose that $Q_i$ has been constructed for $i<j$ and that $(*)$ holds for $j$. Let $G_0\supseteq G_1\supseteq\cdots$ be a neighbourhood base of open sets at $a$. As $Z$ is regular, their closures also form a neighbourhood base, and we may assume that $b\notin\overline{G_m}$ for all $m$. We claim that some $Q_j=G_m$ satisfies $(*)$ for $j+1$. If not, there are $v^m\in Z^{\mathbb N}$ with $v^m_i\in\overline{Q_i}$ for $k\le i<j$, with $v^m_j\in\overline{G_m}$ and $\operatorname{cut}_{j+1}(v^m)\notin W$. After passing to a subsequence $v^m$ converges to some $v\in Z^{\mathbb N}$. Then $v_i\in\overline{Q_i}$ for $k\le i<j$ and $v_j=a$. So $\operatorname{cut}_{j+1}(v)=\operatorname{cut}_j(v)\in W$. By continuity $\operatorname{cut}_{j+1}(v^m)\in W$ for some $m$, a contradiction.

Let $N=\operatorname{Box}_k(Q)$. [This set is open](results/open-boxes.md), and [the set $\operatorname{Box}_k(\overline Q)$ is closed](results/closed-boxes.md). The set $N$ contains $T_k$, since $a\in Q_i$ for all $i\ge k$. Each $y\in\operatorname{Box}_k(\overline Q)$ equals $a$ from some index $j\ge k$ on, so $y=\operatorname{cut}_j(y)\in W$ by $(*)$. Hence $\overline N\subseteq W$.

*The refinement.* Let $(U_n)_{n\in\mathbb N}$ be a cover of $S$ by open sets. As $T_k$ is countably compact, there is a number $m_k\ge k$ with $T_k\subseteq\bigcup_{i<m_k}U_i$. By the claim there is an open set $N_k\supseteq T_k$ with $\overline{N_k}\subseteq\bigcup_{i<m_k}U_i$. Put
$$
V_n=U_n\setminus\bigcup\{\overline{N_k}:m_k\le n\}.
$$
This is an open set, since $m_k\le n$ holds for only finitely many $k$. The sets $V_n$ cover $S$: given $x\in S$, let $n$ be the least index with $x\in U_n$. If $m_k\le n$, then $x\notin\bigcup_{i<m_k}U_i$, and hence $x\notin\overline{N_k}$. So $x\in V_n$. The cover is locally finite, because each $x\in S$ lies in some $T_k$, and its neighbourhood $N_k$ meets $V_n$ only if $n<m_k$. $\blacksquare$
