---
name: Homogeneous spaces of the second category are Baire
kind: implication
hypotheses: [homogeneous, second-category]
conclusion: baire
status: lean
lean: TopologyByExample.homogeneous_not_isMeagre_univ_baireSpace
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space of the [second category](../properties/second-category.md) is a [Baire space](../properties/baire.md).

## Proof

By Banach's category theorem, the union of any family of open meagre sets is meagre. Suppose $X$ is not a Baire space. Then there is a nonempty open meagre set $U$. For each $x \in X$, homogeneity gives a homeomorphism carrying a point of $U$ to $x$, so $x$ lies in an open meagre set. The union of all open meagre sets is therefore $X$, and it is meagre by Banach's theorem, contradicting that $X$ is of the second category. $\blacksquare$
