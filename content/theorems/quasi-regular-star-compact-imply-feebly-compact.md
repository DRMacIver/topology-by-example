---
name: Quasi-regular star-compact spaces are feebly compact
kind: implication
hypotheses: [star-compact, quasi-regular]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.feeblyCompact_of_quasiRegular
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[star-compact](../properties/star-compact.md) space is
[feebly compact](../properties/feebly-compact.md).

## Proof

Each nonempty open set contains the closure of a nonempty open
set, hence the closure of a singleton. Thus every locally finite
sequence of open sets has
[only finitely many nonempty terms](star-selections-locally-finite-open-families.md).
The [local finiteness criterion](feebly-compact-local-finiteness-criterion.md)
gives feeble compactness. $\blacksquare$
