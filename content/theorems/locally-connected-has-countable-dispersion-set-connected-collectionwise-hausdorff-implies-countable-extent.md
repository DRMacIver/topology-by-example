---
name: Countable extent in connected locally connected collectionwise Hausdorff spaces with a countable dispersion set
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, connected, collectionwise-hausdorff]
conclusion: countable-extent
status: lean
lean: TopologyByExample.DispersionOpenCovers.countableExtent
---
## Statement

Every [connected](../properties/connected.md)
[locally connected](../properties/locally-connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [countable extent](../properties/countable-extent.md).

## Proof

We may assume there are at least two points. Let $D$ be a countable
dispersion set. Give the points of a closed discrete set pairwise
disjoint open neighbourhoods. Each point is closed in the space,
hence cannot be isolated by connectedness. Each neighbourhood must
therefore meet $D$, since
[open sets missing $D$ consist of isolated points](locally-connected-has-countable-dispersion-set-connected-implies-weakly-lindelof.md).
Picking a point of $D$ in each neighbourhood gives an injection into
a countable set. $\blacksquare$
