---
name: 'Finite neighbourhoods from a locally finite base in a $\Delta$-space'
kind: implication
hypotheses: [delta-set-space, locally-finite-base]
conclusion: locally-finite
status: lean
lean: TopologyByExample.DeltaSetSpace.locallyFinite
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) with a
[locally finite base](../properties/locally-finite-base.md) is
[locally finite](../properties/locally-finite.md).

## Proof

Choose at each point a neighbourhood $V$ meeting only finitely
many basic open sets. Only finitely many different families of
basic neighbourhoods can therefore occur among points of $V$.
All points with the same family lie in the closure of any one of
them, since every open set containing one contains them all.
These closures are [finite](delta-set-space-finite-closures.md),
so $V$ is finite. $\blacksquare$
