---
name: 'Locally separable collectionwise Hausdorff W-spaces with open or closed singletons'
kind: implication
hypotheses: [w-space, locally-separable, collectionwise-hausdorff, t-half]
conclusion: first-countable
status: lean
lean: TopologyByExample.WSpace.first_collectionwise
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_{1/2}$](../properties/t-half.md) [$W$-space](../properties/w-space.md)
is [first countable](../properties/first-countable.md).

## Proof

An open singleton is its own neighbourhood base. Every point
[specialises to a closed point](t-half-closed-specialisations.md).
For a closed singleton $\{x\}$ inside an open set $U$, the
[W-game separation argument](w-space-collectionwise-hausdorff-separation.md)
therefore gives an open neighbourhood of $x$ with closure in
$U$. The interior of that closure is regular open, so the
[countable family of regular open neighbourhoods](w-space-locally-separable-regular-open.md)
is a base at $x$. $\blacksquare$
