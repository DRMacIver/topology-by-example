---
name: Nonempty compact sets of countable character and the single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.SinglePointBlowUp.compactCountableCharacter_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) of $X$ has
[a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md) if and only if $X$ does.

## Proof

The retraction onto $X$ is surjective and induces the topology on the blow-up.
Thus the [theorem on inducing surjections](has-compact-set-of-countable-character-inducing-surjections.md)
gives both directions, including the case of an empty base. $\blacksquare$
