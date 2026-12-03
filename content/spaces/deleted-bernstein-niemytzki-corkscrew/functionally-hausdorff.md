---
value: true
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.functionallyHausdorffSpace
---
Let $x, z \in Y$ be distinct points. At least one of $x$ and $z$ is an ordinary point $q_n(y)$ for some $n \in \mathbb{Z}$ and $y \in N$; replacing $f$ by $1 - f$ if necessary, it suffices to construct a continuous function $f : Y \to I$ with $f(q_n(y)) = 1$ and $f(z) = 0$.

Because $Y$ is [Hausdorff](t2.md), $\{z\}$ is closed in $Y$, so each preimage $q_j^{-1}(\{z\})$ is closed in $N$. The Niemytzki plane $N$ is [completely regular](../niemytzki-plane/completely-regular.md). We consider three cases.

*Case 1: $y \in H$.* Let $m$ be the even integer such that $q_n(y) = q_m(y) = q_{m+1}(y)$, and set $F = K \cup q_m^{-1}(\{z\}) \cup q_{m+1}^{-1}(\{z\})$. Because $H$ and $K$ are disjoint and $q_m(y) = q_{m+1}(y) \ne z$, $F$ is closed in $N$ and $y \notin F$. Choose a continuous function $g : N \to I$ with $g(y) = 0$ and $g = 1$ on $F$. Define $f : Y \to I$ to equal $1 - g(w)$ at $q_m(w)$ and $q_{m+1}(w)$ for $w \in N$, and $0$ at all other points of $Y$ (including $a^+$). Because $1 - g$ vanishes on $K$, this agrees on the seams between levels $m - 1$ and $m$ and between levels $m + 1$ and $m + 2$, and matches on the seam $H$ between levels $m$ and $m + 1$. Thus $f \circ q_j = 1 - g$ for $j \in \{m, m + 1\}$ and $f \circ q_j = 0$ for all other $j$, so $f$ is continuous on $Y$, with $f(q_n(y)) = 1 - g(y) = 1$ and $f(z) = 0$.

*Case 2: $y \in K$.* Choose the odd integer $m$ such that $q_n(y) = q_m(y) = q_{m+1}(y)$, set $F = H \cup q_m^{-1}(\{z\}) \cup q_{m+1}^{-1}(\{z\})$, and define $f$ in the same way from a continuous $g : N \to I$ with $g(y) = 0$ and $g = 1$ on $F$.

*Case 3: $y \notin H \cup K$.* Set $F = H \cup K \cup q_n^{-1}(\{z\})$. Choose a continuous $g : N \to I$ with $g(y) = 0$ and $g = 1$ on $F$, and define $f(q_n(w)) = 1 - g(w)$ for $w \in N$ and $f = 0$ elsewhere on $Y$. Because $1 - g$ vanishes on $H \cup K$, $f$ is well defined and continuous, with $f(q_n(y)) = 1$ and $f(z) = 0$.

In all cases, $x$ and $z$ are separated by a continuous function into $I$, so $Y$ is functionally Hausdorff. $\blacksquare$
