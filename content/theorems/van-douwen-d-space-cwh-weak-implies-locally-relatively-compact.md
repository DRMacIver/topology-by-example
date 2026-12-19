---
name: Compact neighbourhood closures in collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_weak
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).
In fact every relatively compact subset has compact closure, even
without weak local compactness.

## Proof

Each point $x$ [specialises to a closed point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md)
$p$. Let $A$ be relatively compact, meaning that each open cover of $X$
has a finite subfamily covering $A$. We show that $\overline A$ is compact.

Let $D$ be closed and discrete in $\overline A$ and hence in $X$.
For each $x$, expand the closed discrete set $D\cup\{p\}$ by pairwise
disjoint open neighbourhoods, using a closed specialisation $p$ of $x$.
The neighbourhood of $p$ contains $x$ and its closure misses $D\setminus\{p\}$.
Finitely many such neighbourhoods cover $A$, so their closures cover
$\overline A$. Thus $D$ is finite.

Given an ambient open cover of $\overline A$, assign each point there a
member containing it and every other point the complement of $\overline A$.
A closed discrete kernel meets $\overline A$ in a finite set. The members
assigned to these finitely many points cover $\overline A$.

Now take the interior of a compact neighbourhood at each point. Its
closure is compact by the preceding argument. $\blacksquare$
