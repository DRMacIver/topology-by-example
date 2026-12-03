---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_perfectlyNormalSpace
---
We show that $\{x_0\}$ is a closed set in $X$ that is not a $G_\delta$ set, so $X$ is not perfectly normal. For any $y \ne x_0$, there is $A \in P$ with $y(A) \ne x_0(A)$, so $C(y, \{A\})$ is an open neighbourhood of $y$ missing $x_0$; hence $\{x_0\}$ is closed.

Suppose for contradiction that $\{x_0\} = \bigcap_{n \in \mathbb{N}} U_n$ for open sets $U_n \subseteq X$. For each $n \in \mathbb{N}$, choose a finite set $F_n \subseteq P$ such that $C(x_0, F_n) \subseteq U_n$, and put $\mathcal{F} = \bigcup_{n \in \mathbb{N}} F_n$. Define $y \in X$ by $y(A) = x_0(A)$ for $A \in \mathcal{F}$ and $y(A) = 0$ for $A \notin \mathcal{F}$. Then $y \in C(x_0, F_n) \subseteq U_n$ for every $n \in \mathbb{N}$, so $y \in \bigcap_{n \in \mathbb{N}} U_n = \{x_0\}$. However, $\operatorname{supp}(y) \subseteq \mathcal{F}$ is countable, whereas $\operatorname{supp}(x_0)$ is uncountable, so $y \ne x_0$, a contradiction. $\blacksquare$
