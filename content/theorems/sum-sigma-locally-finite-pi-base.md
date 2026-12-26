---
name: 'σ-locally finite $\pi$-bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
if and only if both summands do.

## Proof

Each summand is an [open subspace](sigma-locally-finite-pi-base-open-subspace.md).
Conversely, combine the locally finite families of the two summands
in pairs, one pair for each natural number. Each combined family
remains locally finite because every point has a neighbourhood
inside its own summand. Each nonempty open set meets a summand
in a nonempty open set, so it contains a member of the combined
$\pi$-base. $\blacksquare$
