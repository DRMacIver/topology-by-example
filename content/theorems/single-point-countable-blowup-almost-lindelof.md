---
name: Almost Lindelöfness and the countable single-point indiscrete blow-up
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.almostLindelof_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) of $X$ is
[almost Lindelöf](../properties/almost-lindelof.md) if and only if $X$ is almost Lindelöf.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](almost-lindelof-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
