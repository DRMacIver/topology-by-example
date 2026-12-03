---
name: A countable closed refinement with a closed discrete remainder
kind: general
status: lean
lean: TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
concerns:
  properties: [t1, countably-metacompact]
---
## Statement

Let $\{U_i : i \in I\}$ be a countable open cover of a [T₁](../properties/t1.md) space $X$. Suppose there are closed sets $F_{i, n} \subseteq U_i$, for $i \in I$ and $n \in \mathbb{N}$, whose union has a closed discrete complement $R = X \setminus \bigcup_{i \in I} \bigcup_{n \in \mathbb{N}} F_{i, n}$. Then $\{U_i : i \in I\}$ has a [point-finite](../properties/metacompact.md) open refinement.

## Proof

Because $R$ is discrete in the subspace topology, every subset of $R$ — in particular $R \cap U_i$ — is closed in $R$; since $R$ is closed in $X$, each $R \cap U_i$ is closed in $X$. Set $G_{i, 0} = R \cap U_i$ and $G_{i, n+1} = F_{i, n}$ for $i \in I$ and $n \in \mathbb{N}$. Then every $G_{i, m}$ is closed with $G_{i, m} \subseteq U_i$, and since $\{U_i : i \in I\}$ covers $R$, the union $\bigcup_{i \in I} \bigcup_{m \in \mathbb{N}} G_{i, m}$ is all of $X$. Applying the [countable-remainder refinement criterion](countable-closed-refinement-countable-remainder.md) with empty remainder yields a point-finite open refinement of $\{U_i : i \in I\}$. $\blacksquare$
