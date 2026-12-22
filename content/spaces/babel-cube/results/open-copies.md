---
name: Every point has a base of open copies of the cube
status: lean
lean: TopologyByExample.BabelCube.exists_open_homeomorph
order: 4
---
## Statement

For every point $x \in \mathcal{B}$ and every neighbourhood $U$ of $x$ there is an open set $V$
with $x \in V \subseteq U$ that is homeomorphic to $\mathcal{B}$.

## Proof

Each factor $X$ is finite, so $x_X$ has a smallest open neighbourhood $N_X$, the intersection of
its finitely many open neighbourhoods. The sets
$V_E = \{y : y_X \in N_X \text{ for all } X \in E\}$, for finite $E \subseteq \mathcal{F}$, form a
base of open neighbourhoods of $x$, so some $V_E$ lies in $U$. As a subspace, $V_E$ is
homeomorphic to $\prod_{X \in E} N_X \times \prod_{X \notin E} X$. The second factor is
homeomorphic to $\mathcal{B}$, by Step 2 of the proof of
[absorbing countable products of finite T₀ spaces](product-with-finite-spaces.md). The first is a
nonempty finite space, and it is T₀ as a subspace of a product of T₀ spaces, so $\mathcal{B}$
absorbs it by the same result. $\blacksquare$
