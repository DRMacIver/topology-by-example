---
name: Countable extent for collectionwise Hausdorff spaces with finitely generated homology and a countable dispersion set
kind: implication
hypotheses: [finitely-generated-homology, has-countable-dispersion-set, collectionwise-hausdorff]
conclusion: countable-extent
status: lean
lean: TopologyByExample.PathDispersion.countableExtent_of_fg
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with [finitely generated total homology](../properties/finitely-generated-homology.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [countable extent](../properties/countable-extent.md).

## Proof

The integral homology group in degree zero is free abelian on the
path components. Its finite generation gives only finitely many
path components.

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

Every closed point belongs to $\overline A$, since the only
specialisation of a closed point is itself. The points of a closed
discrete set are closed in the ambient space. Give them pairwise
disjoint open neighbourhoods. Each of these meets $A$, so choosing
one member of $A$ in each gives an injection into a countable set. $\blacksquare$
