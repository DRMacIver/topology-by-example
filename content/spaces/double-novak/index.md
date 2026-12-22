---
name: 'Novák’s space with a nonprincipal point doubled'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleNovak.Space
  module: TopologyByExample.Spaces.DoubleNovak
forms:
  subject: 'the doubled Novák space'
---
## Definition

Choose an accumulation point $p$ of the principal ultrafilters in [Novák’s space](../novak-space/index.md). Identify corresponding points other than $p$ in the disjoint sum of two copies, with the quotient topology.

## Description

The two copies of $p$ [cannot be separated](t2.md), although every [compact subset is finite](anticompact.md).
