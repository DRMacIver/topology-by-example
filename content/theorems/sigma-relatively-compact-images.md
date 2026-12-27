---
name: Continuous images of σ-relatively compact spaces
kind: general
concerns: {properties: [sigma-relatively-compact]}
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.image
---
## Statement

Every continuous image of a [σ-relatively compact](../properties/sigma-relatively-compact.md) space is σ-relatively compact.

## Proof

Take a countable cover by relatively compact sets. For a cover of
the image, the preimages cover the domain. Finitely many preimages
cover each given relatively compact set, so finitely many of the
original sets cover its image. $\blacksquare$
