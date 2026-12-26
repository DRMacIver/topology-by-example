---
name: Nonempty compact sets of countable character in countable powers
kind: transfer
operator: countable-power
rule: iff-all
property: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.power_iff
---
## Statement

The power $X^{\mathbb N}$ has a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if $X$ does.

## Proof

*From the base to the power.* Apply the
[countable product theorem](has-compact-set-of-countable-character-countable-products.md).

*From the power to the base.* Apply the
[open map theorem](has-compact-set-of-countable-character-open-images.md)
to a coordinate projection. $\blacksquare$
