---
value: false
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.not_stronglyConnectedSpace
---
Let $p_0 = (0, 1) \in N \setminus L$. Because the Niemytzki plane $N$ is [completely regular](../niemytzki-plane/completely-regular.md) and its $x$-axis $L$ is closed, there is a continuous function $g : N \to I$ with $g(p_0) = 0$ and $g(w) = 1$ for all $w \in L$.

Define $f : X \to \mathbb{R}$ by setting $f(q_0(w)) = 1 - g(w)$ for $w \in N$ and $f(x) = 0$ for all $x \notin q_0(N)$. Because $1 - g(w) = 0$ for every $w \in L = H \cup K$, this agrees on all gluing identifications and satisfies $f \circ q_0 = 1 - g$ and $f \circ q_j = 0$ for every $j \ne 0$. Hence $f \circ q_j$ is continuous on $N$ for every $j \in \mathbb{Z}$, and $f$ takes the constant value $0 = f(a^-) = f(a^+)$ on all levels $j \le -1$ and $j \ge 1$. By the definition of the quotient topology, $f$ is continuous on $X$. Since $f(q_0(p_0)) = 1 \ne 0 = f(a^+)$, $f$ is nonconstant, so $X$ is not strongly connected. $\blacksquare$
