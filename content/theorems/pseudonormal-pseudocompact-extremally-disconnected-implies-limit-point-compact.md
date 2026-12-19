---
name: Limit point compactness in extremally disconnected pseudonormal pseudocompact spaces
kind: implication
hypotheses: [pseudonormal, pseudocompact, extremally-disconnected]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_extremallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[pseudonormal](../properties/pseudonormal.md)
[pseudocompact](../properties/pseudocompact.md) space is
[limit point compact](../properties/limit-point-compact.md).

## Proof

By extremal disconnectedness and pseudocompactness, every locally
finite sequence of open sets has [only finitely many nonempty terms](extremally-disconnected-pseudocompact-locally-finite-open.md).
In a pseudonormal space the [open expansion argument](pseudonormal-locally-finite-open-limit-points.md)
then gives an accumulation point for every infinite set. $\blacksquare$
