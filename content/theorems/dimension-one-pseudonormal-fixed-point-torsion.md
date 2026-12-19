---
name: Fixed points and torsion in pseudonormal spaces of dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, pseudonormal, fixed-point-property]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.pseudo_fixed
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has the [fixed point property](../properties/fixed-point-property.md),
then it has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each point [specialises to a closed point](fixed-point-property-closed-specialization.md).
Since a closed singleton is countable, pseudonormality separates it
by disjoint open sets from any closed discrete set missing it.
Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
