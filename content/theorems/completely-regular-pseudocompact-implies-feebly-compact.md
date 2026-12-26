---
name: Completely regular pseudocompact spaces are feebly compact
kind: implication
hypotheses: [completely-regular, pseudocompact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.of_completelyRegular
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md) space is
[feebly compact](../properties/feebly-compact.md).

## Proof

By complete regularity and pseudocompactness, each locally finite family of open sets has
[only finitely many nonempty terms](pseudocompact-locally-finite-open.md).
The [local finiteness criterion](feebly-compact-local-finiteness-criterion.md) now applies. $\blacksquare$
