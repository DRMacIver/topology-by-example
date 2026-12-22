---
name: Collectionwise Hausdorffness for spaces with indiscrete fibres
kind: general
concerns: {properties: [artinian, collectionwise-hausdorff, has-closed-point]}
status: lean
lean: TopologyByExample.IndiscreteFibres.collectionwiseHausdorff_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over an [Artinian](../properties/artinian.md) space $X$.
Then $Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
if and only if every point of $X$ has at most one closed specialisation
whose fibre is a singleton.

## Proof

By the [closed point criterion](indiscrete-fibres-closed-isolated.md)
and the fact that $p$ preserves and reflects specialisation, the stated
condition says that every point of $Y$ has at most one closed
specialisation. This is necessary because any pair of distinct closed
points forms a closed discrete set, and disjoint neighbourhoods of them
would be impossible if one point specialised to both.

Conversely, every point of a closed discrete set is closed.
Its least open neighbourhood exists since $Y$ is
[Artinian](artinian-indiscrete-fibres.md), hence
[Alexandrov](artinian-implies-alexandrov.md).
These least neighbourhoods are pairwise disjoint by the condition. $\blacksquare$
