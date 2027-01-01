---
value: true
status: lean
lean: TopologyByExample.NextGraphs.alpha_two
lean_proof: TopologyByExample.NextGraphs.alpha_two required_pos_bounding_2d_number_2d_aleph_2d_one
---
Let $(S_i)_{i\in\mathbb N}$ be countably infinite sets converging to
$p$. Each $S_i$ [meets every graph finitely](results/convergence.md).
For $m\in\mathbb N$ put
$$
F_m=\{(n,k)\in\mathbb N^2:n+k=m\}.
$$
These diagonals are finite and pairwise disjoint. Each graph satisfies
$J_\xi\subseteq\bigcup_{m\in T_\xi}F_m$, since the coordinate sum
of its point in $R_n$ is $q_\xi(n)\in T_\xi$.

Apply the [simultaneous intersection theorem](../../theorems/alpha-2-almost-decreasing-finite-sets.md)
to the diagonals and graphs, identifying $X$ with $\mathbb N$ by a
bijection. Each $\xi<\omega_1$ has only countably many predecessors,
fewer than $\mathfrak b$. The sets $T_\xi$ decrease modulo finite sets
and their increasing enumerations are unbounded. The theorem gives
$A\subseteq\bigcup_i S_i$ meeting every $S_i$ infinitely and every
$J_\xi$ finitely. Thus $A$ is countably infinite and converges to $p$.
No infinite set converges to an isolated point. $\blacksquare$
