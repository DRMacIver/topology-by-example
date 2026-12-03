---
value: false
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace
lean_proof: TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one
---
For each $n \in \mathbb{N}$, define $g_n : X \to \mathbb{R}$ by $g_n(\alpha) = f_\alpha(n)$. Each $g_n$ is continuous (in fact locally constant), because for every $\beta \in X$ and every $\gamma \in B(\beta, n + 1)$ we have $f_\gamma(n) = f_\beta(n)$.

Suppose for contradiction that every $g_n$ were bounded above on $X$, and choose for each $n \in \mathbb{N}$ a natural number $h(n) \ge \sup_{\alpha < \omega_1} f_\alpha(n)$. Then $f_\alpha(n) \le h(n)$ for all $\alpha < \omega_1$ and all $n \in \mathbb{N}$, contradicting the [unboundedness of the scale $(f_\alpha)_{\alpha < \omega_1}$](results/unbounded-scale.md). Hence at least one $g_n$ is an unbounded continuous real-valued function on $X$, so $X$ is not pseudocompact. $\blacksquare$
