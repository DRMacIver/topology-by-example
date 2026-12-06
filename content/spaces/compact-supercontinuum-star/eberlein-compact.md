---
value: true
status: lean
lean: TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
---
Define $e : X \to c_0(D \sqcup D)$ by sending $\infty$ to $0$, and sending $(s, u) \in D \times [0, 1)$ to the function with value $1 - u$ at the first copy of $s$, value $u(1 - u)$ at the second copy of $s$, and $0$ at all other coordinates. Every image has at most two nonzero coordinates and thus belongs to $c_0(D \sqcup D)$. As $u \to 1$, both coordinates tend to $0$, so every coordinate map is continuous on $X$. Since $1 - u > 0$ on $[0, 1)$, the coordinates uniquely recover both $s$ and $u = u(1 - u)/(1 - u)$. Thus $e$ is a continuous injection from a compact space into a Hausdorff space, hence an embedding. $\blacksquare$
