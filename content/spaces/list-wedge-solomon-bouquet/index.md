---
name: Wedge of the list space with the bouquet over Solomon's space
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ListWedge.Solomon
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the wedge of the list space with the bouquet over Solomon's space
---
## Definition

Let $L$ be the [countable list space](../list-dispersion-space/index.md), with dispersion point $p$, and consider the Knaster–Kuratowski bouquet $B(D)$ over a space $D$ (defined as for the [bouquet over the Tychonoff plank](../knaster-tychonoff-plank-bouquet/index.md), with $D$ in place of the plank): a copy of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) is attached at each point of $D$ by one foot point, and the apices of all the copies are identified to one apex $a$. Take $D = S$. The space is the wedge sum obtained from the disjoint sum $L \sqcup B(D)$ by identifying $p$ with $a$, with the quotient topology.

Here $S$ is [Solomon's scattered space](../solomon-scattered/index.md).

## Description

The glued point is a [dispersion point](has-dispersion-point.md). The space contains a closed copy of $S$, so it is [not countably metacompact](countably-metacompact.md), and it [lacks the fixed-point property](fixed-point-property.md).
