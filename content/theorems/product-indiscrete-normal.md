---
name: A product with a nonempty indiscrete second factor is normal iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.normal, result.normal]
  - [~arg2.indiscrete, ~result.normal, arg1.normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [normal](../properties/normal.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$, and its closed sets are the sets $F \times Y$ with $F$ closed in $X$.

*If $X$ is normal.* Let $A$ and $B$ be disjoint closed subsets of $X \times Y$. They are $F \times Y$ and $G \times Y$ with $F$ and $G$ closed in $X$, and $F$ and $G$ are disjoint, since $Y$ is nonempty: a point $x \in F \cap G$ would give a point $(x, y) \in A \cap B$. Choose disjoint open sets $U \supseteq F$ and $V \supseteq G$ in $X$. Then $U \times Y$ and $V \times Y$ are disjoint open sets containing $A$ and $B$.

*If $X \times Y$ is normal.* This holds for any nonempty $Y$, by the theorem that [if a product is normal and its second factor is nonempty, its first factor is normal](product-normal-first-factor.md). $\blacksquare$
