---
name: Almost Lindelöfness and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.almostLindelof_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) of $X$ is
[almost Lindelöf](../properties/almost-lindelof.md) if and only if $X$ is almost Lindelöf.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](almost-lindelof-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
