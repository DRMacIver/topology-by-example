---
name: Quasi-H-closedness and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.quasiHClosed_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) of $X$ is
[quasi-H-closed](../properties/quasi-h-closed.md) if and only if $X$ is quasi-H-closed.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](quasi-h-closed-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
