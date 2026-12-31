---
value: false
status: lean
lean: TopologyByExample.GatedContinuumPunctured.not_countableExtent
---
For each $r \in \mathbb{R}$, let $s_r \in [0, 1]^{\mathbb{R}}$ be the indicator function of $\{r\}$. By surjectivity of the [first block projection](../gated-continuum/index.md),
choose a point $q_r$ above $s_r$. Its first block is nonzero, so $q_r\in U_0$.
The distinctness of the first blocks makes $S = \{q_r : r \in \mathbb{R}\}$ uncountable. For any point $x \in U_0$, choose $r_0 \in \mathbb{R}$ with $x_1(r_0) \ne 0$; the open neighbourhood $W = \{y \in U_0 : y_1(r_0) \ne 0\}$ of $x$ meets $S$ only in $q_{r_0}$. Because $U_0$ is Hausdorff (as a subspace of the [Hausdorff](../gated-continuum/t2.md) gated continuum), $W \setminus \{q_{r_0}\}$ is open, so $x$ is not a limit point of $S$ (using $W$ if $x = q_{r_0}$, or $W \setminus \{q_{r_0}\}$ otherwise). $\blacksquare$
