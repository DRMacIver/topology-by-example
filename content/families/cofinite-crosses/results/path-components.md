---
name: Rows as path components
order: 9
when: [large-columns, countable-rows]
status: lean
lean: TopologyByExample.CofiniteCross.path_component
---
## Statement

If $|A|\geq\mathfrak c$ and $B$ is countable, the path components are
exactly the rows.

## Proof

By the [coordinate criterion](paths.md), it suffices to describe the paths
in the two cofinite factors. The first factor is
[path connected](../../cofinite-topology/values/injectively-path-connected.md).
In the second [each path component is a singleton](../../cofinite-topology/results/path-components-points.md).
$\blacksquare$
