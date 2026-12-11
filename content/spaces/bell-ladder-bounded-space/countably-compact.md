---
value: true
status: lean
lean: TopologyByExample.BellLadder.instCountablyCompactSpace
---
We show that every sequence $x_0, x_1, \dots$ in $X$ has a cluster point in $X$.

Choose $\alpha_n < \omega_1$ such that $x_n$ is bounded at $\alpha_n$, and let $\gamma = \sup_n \alpha_n$, a countable
ordinal. Every $x_n$ is bounded at $\gamma$. The set $K_\gamma$ of points of $K$ bounded at $\gamma$ is the intersection of $K$ with
the sets $\{z : z(\beta, t) = 0\}$, $\beta \ge \gamma$, which are closed. So $K_\gamma$ is a closed subset of the compact
space $\{0, 1\}^I$ and is compact. The sequence therefore has a cluster point $y$ in $K_\gamma$. The point $y$ is in $K$ and is
bounded at $\gamma$, so $y \in X$, and $y$ is a cluster point of the sequence in $X$. $\blacksquare$
