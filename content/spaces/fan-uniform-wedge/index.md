---
name: Apex wedge of the fan test tree and the uniform bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FanUniformWedge.Space
  module: TopologyByExample.Spaces.FanUniformWedge
forms:
  subject: the apex wedge of the fan test tree and the uniform bridge tree
---
## Definition

Take the [fan test tree](../fan-test-tree/index.md) and the
[uniform bridge tree](../uniform-bridge-tree/index.md) with the same
ultrafilter on $I=\omega_1\times\mathbb N$. In their disjoint union identify
the two apexes labelled $i$ for every $i\in I$. Give the result the
quotient topology.

## Description

Each tree embeds as a closed subspace. Indeed the saturation of a closed
set in one tree adds only a subset of the apexes in the other tree, and
every such subset is closed. The space combines the
[large cardinality](cardinality-at-most-2-to-c.md) of the fan test tree
with the [uncountable tightness](countable-tightness.md) of the uniform
bridge tree. It remains [biconnected](biconnected.md).
