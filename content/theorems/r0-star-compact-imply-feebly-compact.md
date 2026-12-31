---
name: Star-compact R₀ spaces are feebly compact
kind: implication
hypotheses: [r0, star-compact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.feeblyCompact_of_r0
---
## Statement

Every [star-compact](../properties/star-compact.md)
[R₀](../properties/r0.md) space is
[feebly compact](../properties/feebly-compact.md).

## Proof

In an [R₀ space](../properties/r0.md) every open set contains the
closure of each of its points. Thus every locally finite sequence
of open sets has
[only finitely many nonempty terms](star-selections-locally-finite-open-families.md).
Apply the [local finiteness criterion](feebly-compact-local-finiteness-criterion.md).
$\blacksquare$
