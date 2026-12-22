---
name: Shrinking open covers of proximal spaces
origin: literature
status: solved-here
settled_by: Every open cover of a proximal space admits a shrinking.
lean:
  - declaration: TopologyByExample.ProximalSpace.shrinking
    statement: Every proximal space has the shrinking property.
properties: [proximal, shrinking]
combinations: [[proximal, ~shrinking]]
references:
  - {source: qagt-v32n2-p79-nyikos, locator: "Problems 11 and 12, p. 88"}
---
## Statement

Does every [proximal space](../properties/proximal.md) have the
[shrinking property](../properties/shrinking.md)?

## Solution

Yes. The [shrinking theorem for proximal spaces](../theorems/proximal-implies-shrinking.md)
applies to covers of arbitrary cardinality, including well-ordered
increasing covers. Its proof uses the winning strategy twice. One play
detects convergence into a given member of the cover. Another produces
closed subsets of the cover members that together cover the space.

## Discussion

The question includes the case of Hausdorff spaces. The definition of
proximality used here also allows nonseparated uniformities.

Every proximal space is
[collectionwise normal](../theorems/proximal-implies-collectionwise-normal.md)
and [countably paracompact](../theorems/proximal-implies-countably-paracompact.md).
The latter conclusion gives locally finite open refinements of countable covers.
