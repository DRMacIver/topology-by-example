---
name: Rationally tilted sheet quotient over the double arrow square
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.SheetQuotient.apex⟩"}
lean:
  type: TopologyByExample.SheetQuotient.DoubleArrowSqSpace
  module: TopologyByExample.Spaces.SheetQuotient
forms:
  subject: the rationally tilted sheet quotient over the double arrow square
---
## Definition

Let $D^2$ be the [square of the double arrow space](../double-arrow-square/index.md) and $S$ the
[rationally tilted sheets of the Knaster–Kuratowski fan](../rationally-tilted-sheets/index.md)
with dispersion point $a \in S$. Form the quotient of $D^2 \times S$ obtained by collapsing
$D^2 \times \{a\}$ to a single point.
