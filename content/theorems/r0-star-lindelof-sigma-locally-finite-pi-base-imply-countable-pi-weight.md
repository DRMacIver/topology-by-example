---
name: 'Countable $\pi$-weight from a σ-locally finite $\pi$-base in star-Lindelöf R₀ spaces'
kind: implication
hypotheses: [r0, star-lindelof, sigma-locally-finite-pi-base]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countablePiWeight_of_r0
---
## Statement

A [star-Lindelöf](../properties/star-lindelof.md)
[R₀](../properties/r0.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Each open set contains the closure of each of its points by
[R₀](../properties/r0.md). Thus every locally finite family
of nonempty open sets is
[countable](star-selections-locally-finite-open-families.md).
The given $\pi$-base is a countable union of such families.
$\blacksquare$
