---
name: Countable extent for collectionwise Hausdorff path-connected spaces with a countable dispersion set
kind: implication
hypotheses: [path-connected, has-countable-dispersion-set, collectionwise-hausdorff]
conclusion: countable-extent
status: lean
lean: TopologyByExample.PathDispersion.countableExtent_of_path
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[path-connected](../properties/path-connected.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [countable extent](../properties/countable-extent.md).

## Proof

By the [path argument](path-connected-has-countable-dispersion-set-implies-weakly-lindelof.md),
there is a countable set $A$ such that each point lies in $\overline A$
or specialises to a member of $A$.

Every closed point belongs to $\overline A$, since the only
specialisation of a closed point is itself. The points of a closed
discrete set are closed in the ambient space. Give them pairwise
disjoint open neighbourhoods. Each of these meets $A$, so choosing
one member of $A$ in each gives an injection into a countable set. $\blacksquare$
