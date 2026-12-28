---
name: 'Quasicircles have bounded turning'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.IsQuasicircle.isBoundedTurning
---
## Statement

A *quasicircle* is the image of the unit circle by a
[quasiconformal homeomorphism of the plane](quasiconformal-relative-distances.md).
Every quasicircle has [bounded turning](bounded-turning-local.md).

## Proof

The [unit circle has bounded turning](bounded-turning-sphere.md), and
[quasiconformal maps preserve it](quasiconformal-bounded-turning.md). $\blacksquare$
