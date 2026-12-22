---
name: Every point has a base of open copies of the cube
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_open_homeomorph
order: 6
---
## Statement

For every point $x \in \mathcal{C}$ and every neighbourhood $U$ of $x$ there is an open set $V$
with $x \in V \subseteq U$ that is homeomorphic to $\mathcal{C}$.

## Proof

As for the [Babel cube](../../babel-cube/results/open-copies.md), some basic open set
$V_E = \{y : y_X \in N_X \text{ for all } X \in E\}$ with $E$ finite lies in $U$, where $N_X$ is
the smallest open neighbourhood of $x_X$ in $X$, and $V_E$ is homeomorphic to
$\prod_{X \in E} N_X \times \prod_{X \notin E} X$. Each $N_X$ is path connected: for $y \in N_X$ every open set
containing $x_X$ contains $y$, so the map sending $[0, 1)$ to $y$ and $1$ to $x_X$ is a
continuous path in $N_X$. So the finite factor $\prod_{X \in E} N_X$ is connected, and it is T₀ as a subspace of a product
of T₀ spaces, so it is [absorbed](product-with-finite-spaces.md), and the second factor is homeomorphic to
$\mathcal{C}$ by the proof of that result. $\blacksquare$
