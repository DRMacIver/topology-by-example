---
value: false
status: lean
lean: TopologyByExample.BellLadder.not_separableSpace
---
Suppose that $x_0, x_1, \dots$ is a dense sequence in $X$ (a sequence exists, with repetitions allowed, because $X$ is nonempty: $g_\emptyset{\restriction}0 \in X$ by Fact 4). Choose
$\alpha_n$ with $x_n$ bounded at $\alpha_n$, and let $\gamma = \sup_n \alpha_n < \omega_1$. The set of points of $X$ bounded at
$\gamma$ is closed in $X$ (it is the intersection of $X$ with closed sets $\{z : z(\beta, t) = 0\}$, $\beta \ge \gamma$) and contains
every $x_n$, so it is all of $X$.

Let $\gamma + 1$ be the successor of $\gamma$, still a countable ordinal. By Fact 4, $g_\emptyset{\restriction}(\gamma + 1) \in X$. Its coordinate at
$(\gamma, \emptyset)$ equals that of $g_\emptyset$, namely $1$ (see the proof that $X$ is not compact). So it is not bounded at $\gamma$, a contradiction.
$\blacksquare$
