---
name: Feeble compactness and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.SinglePointBlowUp.feeblyCompact_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is feebly compact.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](feebly-compact-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
