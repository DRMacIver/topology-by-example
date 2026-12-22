---
name: 'Ordinal spaces of size at least a measurable cardinal'
kind: general
concerns:
  properties: [ordinal-space, compact, lindelof, homeomorphism-fixed-point-property, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_ordinal_profiles
---
## Statement

Suppose that a measurable cardinal exists. Then there is a cardinal $\kappa$ such that the following spaces are
[ordinal spaces](../properties/ordinal-space.md) of
[cardinality at least some measurable cardinal](../properties/below-measurable.md). Here $E$ is the least ordinal of
cardinality $\kappa$ with its order topology, $\mathbb{N}$ is discrete, and $A$ is its [one-point compactification](../operators/one-point-compactification.md).

1. $E$, which is not [Lindelöf](../properties/lindelof.md).
2. $A$, which is [compact](../properties/compact.md) and has the
   [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
3. $A \sqcup A$, which is compact and does not have the homeomorphism fixed-point property.
4. $A \sqcup \mathbb{N}$, which is Lindelöf, not compact, and has the homeomorphism fixed-point property.
5. $A \times \mathbb{N}$, which is Lindelöf, not compact, and does not have the homeomorphism fixed-point property.

## Proof

Let $\kappa$ be the cardinal successor of a measurable cardinal. All five spaces contain a copy of the set $E$, so
their cardinality is at least a measurable cardinal.

*Ordinal spaces.* The space $E$ is an ordinal space by definition, and so is $A$, since
[the one-point compactification of an ordinal space is an ordinal space](one-point-compactification-ordinal-space.md).
The space $A$ is compact and $\mathbb{N}$ is a discrete ordinal space. So the other three spaces are ordinal spaces, by
the theorems on [sums](sum-ordinal-space-compact-summand.md) and
[products](product-ordinal-space-compact-discrete.md) with a compact ordinal space.

*Covering properties.* Every initial segment $\{y : y \le x\}$ of $E$ is open and has cardinality less than $\kappa$.
As $\kappa$ is an uncountable successor cardinal, a countable union of such sets has cardinality less than $\kappa$. So
$E$ is not Lindelöf. The spaces $A$ and $A \sqcup A$ are compact. The spaces $A \sqcup \mathbb{N}$ and
$A \times \mathbb{N}$ are countable unions of compact sets, so they are Lindelöf. The first contains $\mathbb{N}$ as a
closed subspace and the second maps continuously onto $\mathbb{N}$, so neither is compact.

*Fixed points.* Every point of $E$ has a neighbourhood of cardinality less than $\kappa$ in $A$. A neighbourhood of
$\infty$ in $A$ contains the complement of a compact subset of $E$. Such a subset is contained in an initial segment,
so its complement has cardinality $\kappa$. So $\infty$ is the only point of $A$, and also of $A \sqcup \mathbb{N}$, all of
whose neighbourhoods have cardinality at least $\kappa$. Every homeomorphism of either space fixes it. Exchanging the two
copies of $A$ is a homeomorphism of $A \sqcup A$ without fixed points. A bijection of $\mathbb{N}$ without fixed points,
applied to the second coordinate, gives a homeomorphism of $A \times \mathbb{N}$ without fixed points. $\blacksquare$
