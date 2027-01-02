---
name: 'Torsion and local homotopy of paths under countably many homeomorphisms'
kind: implication
hypotheses: [local-path-homotopy, compact-point-closures, finite-dimensional, aspherical, collectionwise-hausdorff, countable-homeomorphism-group]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_cwh_countable
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) with
[compact point closures](../properties/compact-point-closures.md) and
[countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Only [finitely many points](countable-homeomorphism-group-finite-inseparable-points.md)
belong to nonsingleton classes of indistinguishable points.
Each singleton closure is compact and nonempty and so contains
a minimal nonempty closed set, by intersecting descending chains.
Every point in a minimal set has that set as its closure. Thus
the set is either a closed singleton or consists of exceptional points.

Collectionwise Hausdorffness separates a closed point from a closed
discrete set missing it. Adjoin the point to the set, expand to
pairwise disjoint open neighbourhoods and unite those belonging to
the original set.
Now apply the [finite exception criterion](aspherical-torsion-finite-exceptions.md). $\blacksquare$
