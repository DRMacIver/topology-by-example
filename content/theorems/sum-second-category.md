---
name: A disjoint sum is of second category iff some summand is
kind: transfer
operator: sum
clauses:
  - [~result.second-category, arg1.second-category, arg2.second-category]
  - [result.second-category, ~arg1.second-category]
  - [result.second-category, ~arg2.second-category]
status: lean
lean: TopologyByExample.not_isMeagre_univ_sum_iff
lean_proof: '⟨fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.1 h, fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inr h)⟩'
---
## Statement

$X \sqcup Y$ is [of second category](../properties/second-category.md) if and only if $X$ or $Y$ is of second category.

## Proof

A set is *nowhere dense* if its closure has empty interior. A space is of second category if it is not the union of countably many nowhere dense subsets. Since $X$ is closed in $X \sqcup Y$, the closure in $X \sqcup Y$ of a set $A \subseteq X$ lies in $X$ and equals its closure in $X$. Since $X$ is open, a subset of $X$ has the same interior in $X$ as in $X \sqcup Y$. So a subset of $X$ is nowhere dense in $X$ exactly when it is nowhere dense in $X \sqcup Y$. The same holds for $Y$.

*If $X$ is of second category.* Suppose that $X \sqcup Y = \bigcup_n N_n$ with each $N_n$ nowhere dense in $X \sqcup Y$. Then $X = \bigcup_n (N_n \cap X)$. Each $N_n \cap X$ is nowhere dense in $X \sqcup Y$, as a subset of a nowhere dense set, so it is nowhere dense in $X$. This contradicts the hypothesis, so $X \sqcup Y$ is of second category. Exchanging the roles of $X$ and $Y$ gives the same when $Y$ is of second category.

*If $X \sqcup Y$ is of second category.* Suppose that neither $X$ nor $Y$ is, and write $X = \bigcup_n A_n$ and $Y = \bigcup_n B_n$ with each $A_n$ nowhere dense in $X$ and each $B_n$ nowhere dense in $Y$. These sets are nowhere dense in $X \sqcup Y$, and $X \sqcup Y$ is the union of the countably many sets $A_n$ and $B_n$, a contradiction. $\blacksquare$
