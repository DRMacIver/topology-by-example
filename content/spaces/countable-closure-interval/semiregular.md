---
value: false
status: lean
lean: TopologyByExample.CountableClosureInterval.not_semiregularSpace
---
Let $D=\{1/(n+1):n\in\mathbb N\}$. Its closure in $J$ is $D\cup\{0\}$, so $W=J\setminus D$ is an open neighbourhood of $0$ in $X$. Suppose that $R$ is a regular open set with $0\in R\subseteq W$. There are an open neighbourhood $U$ of $0$ in $J$ and a countable set $C$ with $U\setminus C\subseteq R$. Every neighbourhood in $X$ of a point of $U$ contains uncountably many points of $U$, so it meets $U\setminus C$. Hence the closure of $R$ contains $U$, and since $U$ is open and $R$ is regular open, $U\subseteq R$. But $U$ contains points of $D$, a contradiction. $\blacksquare$
