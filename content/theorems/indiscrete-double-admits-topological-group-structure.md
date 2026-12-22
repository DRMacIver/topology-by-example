---
name: "Topological group structures and the indiscrete double"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: admits-topological-group-structure
status: lean
lean: TopologyByExample.IndiscreteProducts.topologicalGroup_iff
---
## Statement

A space $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md) if and only if its [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ does.

## Proof

The open sets of $X\times I$ are the sets $U\times I$ with $U$ open in $X$, so two points with the same first coordinate are indistinguishable, and a bijection of $X\times I$ of the form $(x,i)\mapsto(h(x),\sigma_x(i))$, with $h$ a homeomorphism of $X$ and each $\sigma_x$ a permutation of $I$, is a homeomorphism. Choose a group structure on the set $I$. With the indiscrete topology it is a topological group, and so is its product with a topological group $X$.

Conversely, a topological group is homogeneous, so $X$ is homogeneous because the [indiscrete double reflects homogeneity](indiscrete-double-homogeneous-reflects.md). Hence all its classes of indistinguishable points have the same size, and $X$ is homeomorphic to $X_0\times F$, where $X_0$ is its Kolmogorov quotient and $F$ an indiscrete space of that size. Now $X_0$ is also the Kolmogorov quotient of $X\times I$, and [the Kolmogorov quotient of a topological group is a topological group](kolmogorov-quotient-admits-topological-group-structure.md). So $X_0\times F$ carries a topological group structure by the first part. $\blacksquare$
