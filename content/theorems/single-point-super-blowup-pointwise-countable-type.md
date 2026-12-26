---
name: Pointwise countable type and the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.pointwiseCountableType_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) of $X$ is
[of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](pointwise-countable-type-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
