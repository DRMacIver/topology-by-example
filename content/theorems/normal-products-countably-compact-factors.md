---
name: The countable compactness obstruction for normal products
kind: general
status: lean
lean: TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
concerns:
  properties: [normal, countably-compact, t1]
references:
  - {source: stone-1948-products, locator: "Corollary, p. 981"}
---
## Statement

Let $(X_i)_{i \in J}$ be a family of nonempty [T₁](../properties/t1.md) spaces. If $\prod_{i \in J} X_i$ is [normal](../properties/normal.md), then the set
$$B = \{i \in J : X_i \text{ is not countably compact}\}$$
is countable.

## Proof

For each $i \in B$, since $X_i$ is T₁ and not [countably compact](../properties/countably-compact.md), there is a [closed embedding of discrete $\mathbb{N}$](non-countably-compact-t1-closed-discrete-naturals.md) into $X_i$. Taking the coordinatewise product of these embeddings gives a closed embedding of $\mathbb{N}^B$ into $\prod_{i \in B} X_i$.

Because every factor $X_i$ is nonempty, we may choose a point $q_i \in X_i$ for each $i \in J \setminus B$. Fixing the coordinates outside $B$ to $(q_i)_{i \in J \setminus B}$ embeds $\prod_{i \in B} X_i$ into $\prod_{i \in J} X_i$ onto the subset $\{x \in \prod_{i \in J} X_i : x_i = q_i \text{ for all } i \in J \setminus B\}$, which is closed because each singleton $\{q_i\}$ is closed in the T₁ space $X_i$. Composing the two closed embeddings embeds $\mathbb{N}^B$ as a closed subspace of the normal space $\prod_{i \in J} X_i$.

Because [closed subspaces of normal spaces are normal](closed-subspace-normal.md), $\mathbb{N}^B$ is normal. By the theorem that [an uncountable power of discrete $\mathbb{N}$ is not normal](uncountable-discrete-natural-power-not-normal.md), $B$ must be countable. $\blacksquare$
