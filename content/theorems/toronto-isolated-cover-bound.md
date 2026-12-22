---
name: A lower bound on the size of a subcover in a Toronto space with an isolated point
kind: general
concerns: {properties: [toronto, finite, has-isolated-point, lindelof, compact]}
status: lean
lean: TopologyByExample.TorontoCovers.cover_bound
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md) with an
[isolated point](../properties/has-isolated-point.md), and write $\kappa=|X|$.
There is an open cover $(U_x)_{x\in X}$ with $x\in U_x$ such that
every subcover has at least $\operatorname{cf}(\kappa)$ members.

## Proof

For each $x$ choose an
[open neighbourhood $U_x$ of cardinality less than $\kappa$](toronto-isolated-small-neighbourhoods.md).
Suppose $S\subseteq X$ and $|S|<\operatorname{cf}(\kappa)$.
By the definition of cofinality, $\lambda=\sup_{x\in S}|U_x|$ is less than
$\kappa$. Thus
$$
  \left|\bigcup_{x\in S} U_x\right|\leq |S|\cdot\lambda<\kappa,
$$
since a product of two cardinals below an infinite cardinal is still below it.
These sets cannot cover $X$. $\blacksquare$
