---
name: Closed G-delta sets in countable products
kind: general
status: lean
lean: TopologyByExample.isGδ_closed_pi_of_finite_initial_products
references:
  - {source: heath-michael-1971, locator: "Proposition 2.1, pp. 185–186"}
---
## Statement

Let $(X_n)_{n\in\mathbb N}$ be a sequence of topological spaces. Suppose
every closed subset of each finite initial product
$\prod_{j<n}X_j$ is Gδ. Then every closed subset of
$\prod_{n\in\mathbb N}X_n$ is Gδ.

## Proof

Write $r_n$ for restriction to the first $n$ coordinates. Given an open
set $U$ in the whole product, let $V_n$ be the union of all open subsets
$W$ of the finite initial product such that $r_n^{-1}(W)\subseteq U$.
Every basic product neighbourhood restricts finitely many coordinates,
all contained in some initial segment. Consequently
$$U=\bigcup_{n\in\mathbb N}r_n^{-1}(V_n).$$
Each $V_n^c$ is Gδ by hypothesis. Continuity of $r_n$ makes
$r_n^{-1}(V_n^c)$ Gδ, and their countable intersection is $U^c$.
$\blacksquare$
