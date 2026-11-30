---
name: A product of a space of second category with a nonempty indiscrete space is of second category
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.second-category, result.second-category]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology
lean_proof: "fun _ ↦ TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology.2"
---
## Statement

If $X$ is [of second category](../properties/second-category.md) and $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is of second category.

## Proof

Let $\pi : X \times Y \to X$ be the projection. We show that if $A \subseteq X \times Y$ is nowhere dense, then so is $\pi(A) \subseteq X$. By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the closed sets of $X \times Y$ are the sets $F \times Y$ with $F$ closed in $X$. Such a set contains $A$ exactly when $F$ contains $\pi(A)$, so the closure of $A$ is $\overline{\pi(A)} \times Y$. Its interior is $\operatorname{int}\overline{\pi(A)} \times Y$, which is empty, so $\operatorname{int}\overline{\pi(A)}$ is empty, since $Y$ is nonempty.

Now suppose that $X \times Y$ is the union of countably many nowhere dense sets $A_n$. Since $\pi$ is onto, $X$ is the union of the sets $\pi(A_n)$, which are nowhere dense, so $X$ is not of second category. Hence if $X$ is of second category, so is $X \times Y$. $\blacksquare$

The converse holds for every product: if $X \times Y$ is of second category, so are [both factors](product-second-category-factors.md). The hypothesis that $Y$ is nonempty is needed, since the empty space is not of second category.
