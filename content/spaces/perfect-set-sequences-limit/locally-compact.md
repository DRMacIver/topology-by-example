---
value: false
status: lean
lean: TopologyByExample.PrefixTreeEnd.not_locallyCompactSpace
---
Fix $x\in C$, and suppose that $\infty$ has a compact neighbourhood $K\subseteq X\setminus\{x\}$. Let $U\subseteq K$ be an open set
containing $\infty$. The set $C\setminus U$ is countable, so every neighbourhood of $x$ in $M$ contains a point $e\in C\cap U$, and then it contains
a finite word $e|n\in U$. Hence there is a sequence of finite words $z_0,z_1,\dots$ in $U$ which converges to $x$.

By (2) in the description, the set $S=\{x,z_0,z_1,\dots\}$ is closed in $X$. So $K\cap S=\{z_0,z_1,\dots\}$ is compact, and it is
closed in the Hausdorff space $M$. But it does not contain the limit $x$, a contradiction. $\blacksquare$
