---
name: Subparacompact spaces with unique sequential limits are well-filtered
kind: implication
hypotheses: [unique-sequential-limits, subparacompact]
conclusion: well-filtered
status: lean
lean: TopologyByExample.UniqueLimits.wellFiltered_of_subparacompact
---
## Statement

Every [subparacompact](../properties/subparacompact.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Let $p,q$ be distinct points of a subspace $F$ of $X$. The complements
in $X$ of their singletons form an open cover since
[$X$ is $T_1$](unique-sequential-limits-implies-t1.md). Choose open
refinements as in the definition of subparacompactness. In each
refinement choose a member containing $p$ and another containing $q$.
They are distinct since no member of the original cover contains both.

The traces of the chosen sets on $F$ are nonempty and open in $F$.
A common point would lie in at least two members of every refinement,
whereas each point belongs to exactly one member at some stage.
The [intersection criterion](unique-limits-filtered-intersection.md)
now gives the result. $\blacksquare$
