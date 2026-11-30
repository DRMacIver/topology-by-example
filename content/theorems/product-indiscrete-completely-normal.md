---
name: A product with a nonempty indiscrete second factor is completely normal iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.completely-normal, result.completely-normal]
  - [~arg2.indiscrete, ~result.completely-normal, arg1.completely-normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [completely normal](../properties/completely-normal.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$, and its closed sets are the sets $F \times Y$ with $F$ closed in $X$.

*If $X$ is completely normal.* Let $A, B \subseteq X \times Y$ be separated, and let $A'$ and $B'$ be their images under the projection $\pi : X \times Y \to X$. Since $A \subseteq A' \times Y$, the closure of $A$ lies in $\overline{A'} \times Y$; conversely $\overline{A}$ is closed, so it is $F \times Y$ for a closed $F \subseteq X$, and $F \supseteq A'$, so $\overline{A} = \overline{A'} \times Y$. The sets $A'$ and $B'$ are separated in $X$: if $x \in \overline{A'} \cap B'$, then $x = \pi(b)$ for some $b \in B$, and $b \in \overline{A'} \times Y = \overline{A}$, which is impossible; exchanging the roles of $A$ and $B$ gives $A' \cap \overline{B'} = \emptyset$. Choose disjoint open sets $U \supseteq A'$ and $V \supseteq B'$ in $X$. Then $U \times Y$ and $V \times Y$ are disjoint open sets containing $A$ and $B$.

*If $X \times Y$ is completely normal.* This holds for any nonempty $Y$, by the theorem that [if a product is completely normal and its second factor is nonempty, its first factor is completely normal](product-completely-normal-first-factor.md). $\blacksquare$
