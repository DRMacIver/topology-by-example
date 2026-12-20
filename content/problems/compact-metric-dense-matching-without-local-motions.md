---
name: Dense set matching without local motions on a compact metric space
origin: literature
status: open
studies: [homeomorphism-groups]
properties: [compact, metrizable, countable-dense-homogeneous, strongly-locally-homogeneous]
combinations:
  - [compact, metrizable, countable-dense-homogeneous, ~strongly-locally-homogeneous]
references:
  - source: hrusak-van-mill-2018-cdh-open-problems
    locator: "§2, Problem 1′, and §3.1, Problem 7"
notes: [notes/homeomorphism-groups-study/obstructions.md]
lean:
  - declaration: TopologyByExample.HomeoGroups.compact_cdh_slh_iff_connected
    statement: If every compact connected metrizable countable dense homogeneous space is strongly locally homogeneous, the same holds without the connectedness assumption.
---
## Statement

Can a compact metrizable space be
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
without being [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)?

## Reduction to continua

A positive answer is equivalent to a counterexample among compact connected
metrizable spaces. To see this, suppose every countable dense homogeneous
metrizable continuum is strongly locally homogeneous.

By the [orbit decomposition](../theorems/cdh-orbit-decomposition.md), the
orbits in a compact metrizable countable dense homogeneous space are
clopen, homogeneous and countable dense homogeneous. Compactness makes the
partition finite.

In a totally disconnected orbit there is a clopen base by compactness.
Given two distinct points of a clopen set, choose a homeomorphism carrying
the first to the second. Restrict it to a clopen neighbourhood of the
first point so small that it and its image are disjoint and lie inside
the given set. Exchange these two neighbourhoods using the restriction
and its inverse, fixing everything else.

Every other orbit has
[open components](../theorems/homogeneous-cdh-open-components.md).
Again there are finitely many, all homeomorphic. To match two countable
dense sets in one component, copy each to every component using fixed
identifications. A homeomorphism of the orbit matching the two unions
permutes components. Its restriction to the chosen component, followed
by the identification back, matches the original sets. Each component is
therefore a countable dense homogeneous continuum, so the hypothesis
supplies local motions on it.

In both cases the local motions extend by the identity across the
complement of the clopen piece. $\blacksquare$
