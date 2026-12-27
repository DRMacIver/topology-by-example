---
name: Quasi-regularity and the countable single-point indiscrete blow-up
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: quasi-regular
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.quasiRegular_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) of $X$ is
[quasi-regular](../properties/quasi-regular.md) if and only if $X$ is quasi-regular.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](quasi-regular-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
