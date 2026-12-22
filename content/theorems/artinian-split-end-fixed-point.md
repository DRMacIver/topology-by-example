---
name: Extending a fixed-point-free map across two upper summands
kind: general
concerns: {properties: [fixed-point-property]}
status: lean
lean: TopologyByExample.ArtinianEnds.End.split_not_fixed
---
## Statement

Form the [ordinal sum](artinian-ordinal-sum-properties.md) $Z+(T\sqcup S)$
with $T$ and $S$ nonempty, using the description by open sets for
arbitrary spaces. If $Z$ fails the [fixed-point property](../properties/fixed-point-property.md),
so does the sum.

## Proof

Use a fixed-point-free continuous map of $Z$ on the lower summand.
Send all of $T$ to one point of $S$ and all of $S$ to one point of $T$.
The map is continuous on each summand. The inverse image of an open
set meeting either upper summand contains the whole lower summand,
so the map is continuous everywhere. It has no fixed point.
$\blacksquare$
