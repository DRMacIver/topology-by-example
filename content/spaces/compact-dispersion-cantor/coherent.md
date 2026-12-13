---
value: false
status: lean
lean: TopologyByExample.MainClosures.compactDispersionCantor_not_coherentSpace
---
## Proof

Let $x_0 = 0^{\omega}$, $y_1 = (1, 0, 0, \dots)$, and $y_2 = (0, 1, 1, \dots)$, and take a sequence $x^{(n)} \to x_0$ of distinct points in $C \setminus \{x_0\}$. Each of the sets $K_1 = \{q(x^{(n)}, y_1) : n \in \mathbb{N}\} \cup \{q(x_0, y_1)\}$ and $K_2 = \{q(x^{(n)}, y_1) : n \in \mathbb{N}\} \cup \{q(x_0, y_2)\}$ is compact and saturated (since $X$ is $T_1$), yet their intersection $K_1 \cap K_2 = \{q(x^{(n)}, y_1) : n \in \mathbb{N}\}$ is an infinite closed discrete subset of $K_1 \cap K_2$ with no cluster point in $K_1 \cap K_2$, hence not compact. $\blacksquare$
