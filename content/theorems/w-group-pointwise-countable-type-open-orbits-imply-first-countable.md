---
name: Subspaces of W-groups with pointwise countable type and open orbits are first countable
kind: implication
hypotheses: [embeds-in-w-group, open-orbits, pointwise-countable-type]
conclusion: first-countable
status: lean
lean: TopologyByExample.Independence.wgroup_firstCountable_orbits
---
## Statement

Every space of [pointwise countable type](../properties/pointwise-countable-type.md)
with [open homeomorphism orbits](../properties/open-orbits.md) that
[embeds in a W-group](../properties/embeds-in-w-group.md) is
[first countable](../properties/first-countable.md).

## Proof

Each orbit is nonempty and open, so
[contains a point with a countable local base](w-group-pointwise-countable-type-countable-character.md).
A homeomorphism takes its countable local base to one at any other point
of that orbit. $\blacksquare$
