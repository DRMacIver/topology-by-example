---
name: Separating closed discrete sets in core-compact σ-discrete F-spaces
kind: implication
hypotheses: [core-compact, pseudonormal, sigma-discrete, f-space]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_coreCompact_sigmaDiscrete
---
## Statement

Every [core-compact](../properties/core-compact.md),
[pseudonormal](../properties/pseudonormal.md),
[σ-discrete](../properties/sigma-discrete.md)
[$F$-space](../properties/f-space.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Core compactness and pseudonormality give each closed point an open
neighbourhood with
[compact closure](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).
That closure is a compact closed neighbourhood. Thus
[the smallest clopen neighbourhoods](closed-points-and-least-clopen-neighbourhoods.md)
separate the points of any closed discrete set. $\blacksquare$
