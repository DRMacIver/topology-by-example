---
name: 'If a product is of second category, so are both factors'
kind: transfer
operator: product
clauses:
  - [~result.second-category, arg1.second-category]
  - [~result.second-category, arg2.second-category]
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_prod_left
lean_proof: '⟨TopologyByExample.not_isMeagre_univ_of_prod_left, TopologyByExample.not_isMeagre_univ_of_prod_right⟩'
---
## Statement

If $X \times Y$ is [of second category](../properties/second-category.md), then $X$ and $Y$ are both of second category.

## Proof

A set is *nowhere dense* if its closure has empty interior, and a space is of second category if it is not the union of countably many nowhere dense subsets. Suppose that $X$ is not of second category, and write $X = \bigcup_n A_n$ with each $A_n$ nowhere dense in $X$. Then $X \times Y = \bigcup_n (A_n \times Y)$.

Each $A_n \times Y$ is nowhere dense in $X \times Y$: its closure lies in the closed set $\overline{A_n} \times Y$, and if a nonempty open set $W$ lay in $\overline{A_n} \times Y$, it would contain a nonempty open box $U \times V$, and then the nonempty open set $U$ would lie in $\overline{A_n}$. So $X \times Y$ is not of second category. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
