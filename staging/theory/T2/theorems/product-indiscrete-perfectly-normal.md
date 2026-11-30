---
name: A product with a nonempty indiscrete second factor is perfectly normal iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.perfectly-normal, result.perfectly-normal]
  - [~arg2.indiscrete, ~result.perfectly-normal, arg1.perfectly-normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$, and its closed sets are the sets $F \times Y$ with $F$ closed in $X$.

*If $X$ is perfectly normal.* First, $X \times Y$ is normal: disjoint closed sets $F \times Y$ and $G \times Y$ have disjoint closed traces $F$ and $G$ (since $Y$ is nonempty), which have disjoint open neighbourhoods $U$ and $V$ in $X$, and then $U \times Y$ and $V \times Y$ are disjoint open sets containing them. Next, a closed set of $X \times Y$ is $F \times Y$ with $F$ closed in $X$, so $F = \bigcap_n G_n$ for open sets $G_n$ of $X$, and $F \times Y = \bigcap_n G_n \times Y$ is a $G_\delta$ set.

*If $X \times Y$ is perfectly normal.* This holds for any nonempty $Y$, by the theorem that [if a product is perfectly normal and its second factor is nonempty, its first factor is perfectly normal](product-perfectly-normal-first-factor.md). $\blacksquare$
