---
name: Feeble compactness and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.feeblyCompact_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is feebly compact.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](feebly-compact-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
