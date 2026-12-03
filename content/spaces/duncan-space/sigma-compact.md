---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_sigmaCompactSpace
---
Suppose $X = \bigcup_{n \in \mathbb{N}} C_n$, where each $C_n$ is compact. For each $n$, the
$n$-th coordinate projection $x \mapsto x_n$ from $X$ to the discrete space $\mathbb{N}$ is
continuous, so the image of $C_n$ is a compact, hence finite, subset of $\mathbb{N}$; choose
an upper bound $b_n \in \mathbb{N}$ for it.

Recursively choose a strictly increasing sequence $x = (x_0, x_1, \dots)$ of positive integers
satisfying
$$x_n \ge (n + 1)^2 \quad \text{and} \quad x_n > b_n$$
for every $n \in \mathbb{N}$. Then $x$ has
[asymptotic density $0$](results/quadratic-density-zero.md), so $x \in X$. However,
$x_n > b_n$ implies $x \notin C_n$ for every $n$, contradicting $X = \bigcup_n C_n$.
$\blacksquare$
