---
value: false
status: lean
lean: TopologyByExample.NextGraphs.not_alpha_half
lean_proof: TopologyByExample.NextGraphs.not_alpha_half required_pos_bounding_2d_number_2d_aleph_2d_one
---
The rows $R_n$ are pairwise disjoint countably infinite sets
[converging to $p$](almost-discrete.md). Suppose a set $A$ converges
to $p$ and $D=\{n:R_n\setminus A\text{ is finite}\}$ is infinite.
For each $m$ choose $d_m\in D$ with $d_m>m$ and $b_m\in\mathbb N$
such that $(d_m,k)\in A$ whenever $k>b_m$.

Fix $\xi<\omega_1$. Since [$A\cap J_\xi$ is finite](results/convergence.md),
this intersection misses $R_{d_m}$ for all sufficiently large $m$. The marked point
$(d_m,q_\xi(d_m)-d_m)$ then lies outside $A$, so its second coordinate
is at most $b_m$. As $q_\xi$ is nondecreasing,
$$
q_\xi(m)\le q_\xi(d_m)\le d_m+b_m.
$$
Thus $m\mapsto d_m+b_m$ eventually dominates every $q_\xi$,
contradicting [unboundedness](results/unbounded.md). $\blacksquare$

Consequently $X$ also [fails $\alpha_1$](../../theorems/alpha-1-implies-alpha-1-5.md).
Since $X$ has [$\alpha_2$](alpha-2.md), it
[fails the full transversal dichotomy](../../theorems/alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md).
