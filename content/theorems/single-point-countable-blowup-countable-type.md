---
name: Countable type and the countable single-point indiscrete blow-up
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.countableType_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) of $X$ is
[of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](countable-type-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
