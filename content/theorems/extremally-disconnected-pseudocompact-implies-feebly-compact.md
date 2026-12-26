---
name: Extremally disconnected pseudocompact spaces are feebly compact
kind: implication
hypotheses: [extremally-disconnected, pseudocompact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.of_extremallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[pseudocompact](../properties/pseudocompact.md) space is [feebly compact](../properties/feebly-compact.md).

## Proof

A locally finite family of open sets in such a space has
[only finitely many nonempty members](extremally-disconnected-pseudocompact-locally-finite-open.md).
Applying this to sequences gives the
[local finiteness criterion](feebly-compact-local-finiteness-criterion.md). $\blacksquare$
