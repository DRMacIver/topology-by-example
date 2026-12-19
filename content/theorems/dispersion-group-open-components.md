---
name: "Open components in groups of second category with a countable dispersion set"
kind: implication
hypotheses: [admits-topological-group-structure, has-countable-dispersion-set, second-category, ~totally-disconnected]
conclusion: open-components
status: lean
lean: TopologyByExample.DispersionGroups.openComponents
---
## Statement

If a [topological group](../properties/admits-topological-group-structure.md)
of [second category](../properties/second-category.md) has a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and a component with at least two points, all its
[components are open](../properties/open-components.md).

## Proof

Apply the [covering formula](dispersion-group-cover.md) to a component
with at least two points. Components are closed, and inversion and
translation are homeomorphisms. Some member of this countable closed
cover has nonempty interior, since the group is of second category.
Translating an interior point to any prescribed point gives a connected
neighbourhood of that point inside its component. $\blacksquare$
