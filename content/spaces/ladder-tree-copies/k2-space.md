---
value: true
status: lean
lean: inferInstance
---
Let $C\subseteq X$ be a set whose preimage under every continuous map from a compact Hausdorff space to $X$ is closed.
Each set $C_n=\{x\in K:(x,n)\in C\}$ has the same property in $K$, so it is closed, as $K$
[is compactly generated](results/compact-space.md). If $p\in C$, then $C$ is closed.

Let $p\notin C$ and $z\in Z$. The points $(z,n)$ converge to $p$, so $n\mapsto(z,n)$, $\infty\mapsto p$ is a continuous map
from the compact Hausdorff space $\mathbb N\cup\{\infty\}$ to $X$. The preimage of $C$ is closed and does not contain
$\infty$. Hence there is an $m$ with $z\notin C_n$ for all $n\ge m$. By the
[intersection property of neighbourhoods of $z$](results/p-points.md) the set $N=\bigcap_{n\ge m}(K\setminus C_n)$ is a
neighbourhood of $z$. It misses $C_n$ for $n\ge m$. So $X\setminus C$ is open. $\blacksquare$
