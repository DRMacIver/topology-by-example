---
name: Open components give open path components in groups with countable dispersion and infinite fundamental group
kind: implication
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, open-components]
conclusion: open-path-components
status: lean
lean: TopologyByExample.DispersionCosets.openPaths
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md).
If its [components are open](../properties/open-components.md),
then so are its [path components](../properties/open-path-components.md).

## Proof

Each path component
[equals the corresponding connected component](dispersion-group-component-equality.md),
which is open by hypothesis. $\blacksquare$
