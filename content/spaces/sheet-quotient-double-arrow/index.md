---
name: Rationally tilted sheet quotient over the double arrow space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.SheetQuotient.apex⟩"}
lean:
  type: TopologyByExample.SheetQuotient.DoubleArrowSpace
  module: TopologyByExample.Spaces.SheetQuotient
forms:
  subject: the rationally tilted sheet quotient over the double arrow space
---
## Definition

Let $D$ be the [double arrow space](../double-arrow/index.md) and $S$ the
[rationally tilted sheets of the Knaster–Kuratowski fan](../rationally-tilted-sheets/index.md)
with dispersion point $a \in S$. Form the quotient of $D \times S$ obtained by collapsing the
closed fibre $D \times \{a\}$ to a single point.
