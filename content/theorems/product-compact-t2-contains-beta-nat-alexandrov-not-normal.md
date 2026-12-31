---
name: Products of compact Hausdorff spaces containing βℕ with noncompact Alexandrov spaces of weight at most 𝔠 with a generic point are not normal
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.contains-beta-nat, ~arg2.alexandrov, ~arg2.has-generic-point, arg2.compact, ~arg2.weight-at-most-c, ~result.normal]
  - [~arg1.alexandrov, ~arg1.has-generic-point, arg1.compact, ~arg1.weight-at-most-c, ~arg2.compact, ~arg2.t2, ~arg2.contains-beta-nat, ~result.normal]
status: lean
lean: TopologyByExample.compact_t2_containsBetaNat_alexandrov_products_not_normal
lean_proof: "⟨fun _ _ _ _ _ _ hn ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.compact_t2_containsBetaNat_prod_alexandrov_not_normal hnc hn, fun _ _ _ _ _ _ hn ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.alexandrov_prod_compact_t2_containsBetaNat_not_normal hnc hn⟩"
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).
Let $Y$ be a noncompact [Alexandrov](../properties/alexandrov.md) space with a
[generic point](../properties/has-generic-point.md) and
[weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md). Then neither
$X \times Y$ nor $Y \times X$ is [normal](../properties/normal.md).

## Proof

Let $g$ be a generic point of $Y$. Each $y \in Y$ has a least open neighbourhood
$U_y$. Let $S = \{U_y : y \in Y\}$. Every base of $Y$ contains each $U_y$, so
$|S| \le \mathfrak{c}$. Fix an injection $j : S \to \{0, 1\}^{\mathbb{N}}$.

*A map from $X$ onto a compact space containing $\{0, 1\}^S$.* For $n \in \mathbb{N}$
and $\varphi : \{0, 1\}^n \to \{0, 1\}$ consider the point of $\{0, 1\}^S$ whose
coordinate at $U$ is the value of $\varphi$ on the first $n$ terms of $j(U)$. There are
countably many such points. They are dense, because finitely many members of $S$ have
codes with distinct initial segments of some common length $n$, and $\varphi$ can take
any prescribed values on these. An enumeration of the points extends to a continuous map
$\beta\mathbb{N} \to \{0, 1\}^S$. Its image is compact and dense, so the map is onto.

View $\beta\mathbb{N}$ as a closed subspace of $X$. By the Tietze extension theorem each
coordinate of this map extends to a continuous function $X \to [0, 1]$. Together the
extensions form a continuous map $\pi : X \to [0, 1]^S$ whose image $Z$ contains
$\{0, 1\}^S$.

*Reduction to the cube.* The map $\pi : X \to Z$ is closed with compact fibres, so
$\pi \times \mathrm{id}_Y$ is a closed continuous map of $X \times Y$ onto $Z \times Y$.
Normality passes to images under such maps and to closed subspaces. If $X \times Y$ or
the homeomorphic space $Y \times X$ were normal, then so would be
$\{0, 1\}^S \times Y$.

*The product with the cube is not normal.* In $\{0, 1\}^S \times Y$ put
$$
G_i = \{(z, y) \mid z(U) = i \text{ whenever } y \in U \in S\}\qquad(i = 0, 1).
$$
If $(z, y) \notin G_i$, then $z(U) \ne i$ for some $U \in S$ containing $y$, and the points
$(z', y')$ with $z'(U) \ne i$ and $y' \in U$ form an open neighbourhood missing $G_i$.
Thus $G_0$ and $G_1$ are closed. They are disjoint, since $y \in U_y \in S$ for every $y$.

Suppose that $O_0$ and $O_1$ are disjoint open sets containing them, and let
$W_i = \{z \mid (z, g) \in O_i\}$. These are disjoint open subsets of $\{0, 1\}^S$.
If $(z, y) \in G_i$, then $O_i$ contains $\{z\} \times U_y$, and $g \in U_y$, so
$z \in W_i$. We show that each $W_i$ is dense, which is a contradiction. Let finitely many
coordinates $U_1, \dots, U_n \in S$ be prescribed. The least open neighbourhoods
$U_1, \dots, U_n$ are compact, so they do not cover the noncompact space $Y$. Take $y$
outside their union. Some $z$ has the prescribed coordinates at $U_1, \dots, U_n$ and all
other coordinates equal to $i$. Then $(z, y) \in G_i$, and so $z \in W_i$. $\blacksquare$
