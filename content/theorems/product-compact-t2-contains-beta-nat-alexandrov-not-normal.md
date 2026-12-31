---
name: Non-normality of products with compact βℕ-containing and non-compact Alexandrov factors
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.contains-beta-nat, ~arg2.alexandrov, ~arg2.has-generic-point, arg2.compact, ~arg2.weight-at-most-c, ~result.normal]
  - [~arg1.alexandrov, ~arg1.has-generic-point, arg1.compact, ~arg1.weight-at-most-c, ~arg2.compact, ~arg2.t2, ~arg2.contains-beta-nat, ~result.normal]
status: lean
lean: TopologyByExample.compact_t2_containsBetaNat_prod_alexandrov_not_normal
lean_proof: "⟨fun _ _ _ _ _ _ hn ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.compact_t2_containsBetaNat_prod_alexandrov_not_normal hnc hn, fun _ _ _ _ _ _ hn ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.alexandrov_prod_compact_t2_containsBetaNat_not_normal hnc hn⟩"
---
## Statement

Suppose $X$ is [compact](../properties/compact.md), [Hausdorff](../properties/t2.md), and [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), and $Y$ is [Alexandrov](../properties/alexandrov.md), non-compact, of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), with a [generic point](../properties/has-generic-point.md) $g$. Then neither $X \times Y$ nor $Y \times X$ is [normal](../properties/normal.md).

## Proof

Let $S$ be the family of minimal open neighbourhoods $U_y$ ($y \in Y$), where $U_y$ is the intersection of all open sets containing $y$. Because $Y$ is Alexandrov and of weight at most $\mathfrak{c}$, each $U_y$ belongs to a fixed basis of cardinality at most $\mathfrak{c}$, so $|S| \le \mathfrak{c}$ and $S$ embeds into $\{0, 1\}^{\mathbb{N}}$. Extending finitary Boolean maps on $S$ across $\beta\mathbb{N} \subseteq X$ and then to $[0, 1]^S$ via the Tietze extension theorem produces a continuous map $\pi : X \to [0, 1]^S$ whose compact Hausdorff image $Z = \pi(X)$ contains $\{0, 1\}^S$.

Because $Y$ is Alexandrov and $X$ is compact, $\pi \times \mathrm{id}_Y : X \times Y \to Z \times Y$ is a closed continuous surjection, and $\{0, 1\}^S \times Y$ embeds as a closed subspace of $Z \times Y$. Thus normality of $X \times Y$ (or of $Y \times X$, by coordinate exchange) would imply normality of $\{0, 1\}^S \times Y$. In $\{0, 1\}^S \times Y$, the sets
$$
G_0 = \{(z, y) \mid z(U) = 0 \text{ whenever } y \in U \in S\}, \qquad
G_1 = \{(z, y) \mid z(U) = 1 \text{ whenever } y \in U \in S\}
$$
are closed and disjoint. Disjoint open neighbourhoods of $G_0$ and $G_1$ would intersect the slice $\{0, 1\}^S \times \{g\}$ in disjoint open sets $W_0, W_1 \subseteq \{0, 1\}^S$. Since $g \in U$ for every nonempty open set $U$ of $Y$ and no finite collection from $S$ covers the non-compact space $Y$, both $\{z \mid \exists y \in Y,\ (z, y) \in G_0\} \subseteq W_0$ and $\{z \mid \exists y \in Y,\ (z, y) \in G_1\} \subseteq W_1$ are dense in $\{0, 1\}^S$, contradicting $W_0 \cap W_1 = \emptyset$. $\blacksquare$
