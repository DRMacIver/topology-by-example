---
name: 'Countable $\pi$-weight from a σ-locally finite $\pi$-base in quasi-regular star-Lindelöf spaces'
kind: implication
hypotheses: [star-lindelof, quasi-regular, sigma-locally-finite-pi-base]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countablePiWeight_of_quasiRegular
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[star-Lindelöf](../properties/star-lindelof.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Every nonempty open set contains the closure of a nonempty open set
and hence the closure of a singleton. Each locally finite family
in the decomposition of the $\pi$-base consists of nonempty open
sets and is therefore
[countable](star-selections-locally-finite-open-families.md).
The $\pi$-base is a countable union of countable families.
$\blacksquare$
