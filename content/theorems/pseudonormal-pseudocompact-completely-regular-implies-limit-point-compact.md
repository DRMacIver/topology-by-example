---
name: Limit point compactness in completely regular pseudonormal pseudocompact spaces
kind: implication
hypotheses: [pseudonormal, pseudocompact, completely-regular]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_completelyRegular
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudonormal](../properties/pseudonormal.md)
[pseudocompact](../properties/pseudocompact.md) space is
[limit point compact](../properties/limit-point-compact.md).

## Proof

By complete regularity and pseudocompactness, every locally
finite sequence of open sets has [only finitely many nonempty terms](pseudocompact-locally-finite-open.md).
In a pseudonormal space the [open expansion argument](pseudonormal-locally-finite-open-limit-points.md)
then gives an accumulation point for every infinite set. $\blacksquare$
