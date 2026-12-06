---
value: true
status: lean
lean: TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
---
Define $e : X \to c_0(\mathbb{N} \sqcup C)$ by setting $e(x, 0)(n) = x(n)/(n + 1)$ for $n \in \mathbb{N}$ and $e(x, 0)(y) = 0$ for $y \in C$, while $e(x, 1)(n) = x(n)/(n + 1)$ for $n \in \mathbb{N}$, $e(x, 1)(x) = 1$, and $e(x, 1)(y) = 0$ for $y \ne x$. Every image lies in $c_0(\mathbb{N} \sqcup C)$, every coordinate function is continuous (the $n$-th coordinate factors through the continuous projection $X \to C$, and the $y$-th coordinate is the indicator of the clopen singleton $\{(y, 1)\}$), and $e$ is injective. Since $X$ is compact and $c_0(\mathbb{N} \sqcup C)$ is Hausdorff, $e$ is an embedding, so $X$ is Eberlein compact. $\blacksquare$
