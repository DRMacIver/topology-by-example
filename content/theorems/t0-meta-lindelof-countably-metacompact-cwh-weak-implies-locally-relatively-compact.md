---
name: Compact neighbourhood closures in collectionwise Hausdorff countably metacompact meta-Lindelöf T₀ spaces
kind: implication
hypotheses: [t0, countably-metacompact, meta-lindelof, collectionwise-hausdorff, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.meta_weak
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).
In fact every relatively compact subset has compact closure, even
without weak local compactness.

## Proof

Each point $x$ [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
$p$. Let $A$ be relatively compact, meaning that each open cover of $X$
has a finite subfamily covering $A$. We show that $\overline A$ is compact.

Let $D$ be closed and discrete in $\overline A$ and hence in $X$.
For each $x$, expand the closed discrete set $D\cup\{p\}$ by pairwise
disjoint open neighbourhoods, using a closed specialisation $p$ of $x$.
The neighbourhood of $p$ contains $x$ and its closure misses $D\setminus\{p\}$.
Finitely many such neighbourhoods cover $A$, so their closures cover
$\overline A$. Thus $D$ is finite.

It follows that $\overline A$ is countably compact. Otherwise, given
a countable open cover without a finite subcover, choose closed points
outside successive finite initial unions. This is possible since each
nonempty closed set contains a closed point. Their range is infinite,
and each cover member meets it in a finite set of closed points, making
it closed and discrete. Finally, a closed countably compact subset of
a meta-Lindelöf space [is compact](countably-compact-meta-lindelof-implies-compact.md).

Now take the interior of a compact neighbourhood at each point. Its
closure is compact by the preceding argument. $\blacksquare$
