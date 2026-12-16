---
name: 'Countably tight Novák space with a point doubled'
construction: base
lean:
  type: TopologyByExample.DoubleTightNovak.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle04
forms:
  subject: 'the doubled countably tight Novák space'
---
## Definition

Take the [countable tightness modification of Novák’s space](../tight-novak/index.md). Choose the same nonprincipal point as in the [doubled Novák space](../double-novak/index.md). In the disjoint sum of two copies identify corresponding points other than the chosen one, with the quotient topology.

## Description

The principal ultrafilters form a countable set, so they retain the chosen point in their closure. Thus the two origins [cannot be separated](t2.md).
