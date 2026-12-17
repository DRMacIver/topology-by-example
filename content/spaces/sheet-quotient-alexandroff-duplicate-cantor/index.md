---
name: Rationally tilted sheet quotient over the Alexandroff duplicate of the Cantor set
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "letI := TopologyByExample.AlexandroffDuplicateCantor.nonempty; ⟨TopologyByExample.SheetQuotient.apex⟩"}
lean:
  type: TopologyByExample.SheetQuotient.AlexDupCantorSpace
  module: TopologyByExample.Spaces.SheetQuotient
forms:
  subject: the rationally tilted sheet quotient over the Alexandroff duplicate of the Cantor set
---
## Definition

Let $A$ be the [Alexandroff duplicate of the Cantor set](../alexandroff-duplicate-cantor/index.md)
and $S$ the [rationally tilted sheets of the Knaster–Kuratowski fan](../rationally-tilted-sheets/index.md)
with dispersion point $a \in S$. Form the quotient of $A \times S$ obtained by collapsing
$A \times \{a\}$ to a single point.
