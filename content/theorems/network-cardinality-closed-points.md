---
name: Counting points by a σ-locally finite network and closed discrete sets
kind: general
concerns:
  properties: [sigma-locally-finite-network, t0, has-closed-point, closed-discrete-continuum, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.mk_le_of_closedPoints
---
## Statement

Let $X$ be a [T₀](../properties/t0.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
Suppose the closure of each singleton contains a
[closed point](../properties/has-closed-point.md) and every closed discrete
subset of $X$ has cardinality at most $\mathfrak c$. Then $X$ has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$
locally finite. Fix $n$. For each nonempty $E\in\mathcal N_n$ choose
$x_E\in E$ and a closed point $p_E\in\overline{\{x_E\}}$.
The indexed family of singletons $\{p_E\}$ is locally finite, since
an open set containing $p_E$ contains $x_E$. Thus every union of
these singletons is closed and the set of all $p_E$ is closed discrete.
It has cardinality at most $\mathfrak c$ and each point occurs only
finitely often. Hence $|\mathcal N_n|\leq\mathfrak c$.

The whole network therefore has cardinality at most $\mathfrak c$.
Each point belongs to only countably many network members. Their
collection determines which open sets contain the point and hence
determines the point by T₀. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ such collections. $\blacksquare$
