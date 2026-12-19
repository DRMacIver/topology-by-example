---
name: Fixed points and torsion in collectionwise Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, fixed-point-property]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_fixed
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has the [fixed point property](../properties/fixed-point-property.md),
then it has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each point [specialises to a closed point](fixed-point-property-closed-specialization.md).
Given a closed point $p$ outside a closed discrete set $D$, the union
$D\cup\{p\}$ is closed discrete. Expand its points to pairwise
disjoint open sets. The open set at $p$ misses the union of those
at the points of $D$. Thus the
[closed specialisation criterion](dimension-one-separated-specialisations.md)
applies. $\blacksquare$
