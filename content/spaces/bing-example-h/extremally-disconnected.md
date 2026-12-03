---
value: false
status: lean
lean: TopologyByExample.BingExampleH.not_extremallyDisconnected
---
## Proof

For $b \in \{0, 1\}$, let $A_b = \{x \in X \setminus M : x(\emptyset) \equiv 2b \pmod{4}\}$. The sets $A_0$ and $A_1$ are disjoint, and both are open because every point of $X \setminus M$ is isolated.

For each $p \in \mathbb{R}$, $n \in \mathbb{N}$, and $b \in \{0, 1\}$, define $y \in X$ by
$$y(q) = 4(n + 2) + 2b + x_p(q) \qquad (q \in Q).$$
Because $y(q) \ge 4(n + 2) > n + 1 \ge 1$ for every $q \in Q$, we have $y \notin M$, and since $x_p(\emptyset) = 0$ we get $y(\emptyset) = 4(n + 2) + 2b \equiv 2b \pmod{4}$, so $y \in A_b$. Moreover $y(q) \equiv x_p(q) \pmod{2}$ for every $q \in Q$, so $y$ lies in every spike $N(p, F, n)$ of height $n$ at $x_p$. Thus every distinguished point $x_p$ belongs to $\overline{A_0} \cap \overline{A_1}$.

In an [extremally disconnected](../../properties/extremally-disconnected.md) space, the closure $\overline{A_0}$ is open and disjoint from $A_1$, which forces $\overline{A_0} \cap \overline{A_1} = \emptyset$, a contradiction. $\blacksquare$
