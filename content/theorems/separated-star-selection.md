---
name: 'A set with full star meeting each cover member at most once'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.exists_separated_star
---
## Statement

For any cover $\mathcal U$ of a set $X$, there is a set $D\subseteq X$
such that each member of $\mathcal U$ contains at most one point of $D$
and the [star](../properties/strongly-star-compact.md)
$\operatorname{St}(D,\mathcal U)$ is $X$.

## Proof

Order the sets meeting each cover member at most once by inclusion.
A chain has its union as an upper bound, since any two points of the
union lie together in a member of the chain. Choose a maximal such
set $D$ by Zorn's lemma. A point outside its star would lie outside
$D$ and could be adjoined without violating the condition. $\blacksquare$
