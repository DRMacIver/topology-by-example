---
name: 'A weakly Lindelöf space with a σ-locally finite $\pi$-base has countable $\pi$-weight'
kind: implication
hypotheses: [weakly-lindelof, sigma-locally-finite-pi-base]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.countable_of_weaklyLindelof
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md) space with
a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Consider one locally finite family in the decomposition. Cover
the space by open sets each meeting only finitely many members of
that family. Countably many of these open sets have dense union,
so every member of the family meets at least one of them. The
family is therefore countable. A countable union of these families
gives a countable $\pi$-base. $\blacksquare$
