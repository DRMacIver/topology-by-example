---
name: 'Countable compactness of the private sequence extension'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.countably-compact, result.countably-compact]
  - [~result.pseudocompact, arg1.countably-compact]
status: lean
lean: TopologyByExample.FiniteLeafExtension.countablyCompact_lift
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.FiniteLeafExtension.countablyCompact_lift,
  TopologyByExample.FiniteLeafExtension.countablyCompact_of_pseudocompact⟩
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md), so is
its [private sequence extension](../operators/finite-leaf-extension.md).
Conversely [pseudocompactness](../properties/pseudocompact.md) of the
extension implies countable compactness of $X$.

## Proof

Take a sequence in the extension. An added point occurring infinitely
often is a cluster point. Otherwise project the sequence to $X$ and
choose a cluster point $x$ there. Each basic neighbourhood of $x$ in
the extension contains the preimage of a neighbourhood of $x$ apart
from finitely many added points. The sequence eventually avoids these
exceptions, so this basic neighbourhood contains infinitely many terms.

For the converse apply the [section criterion](pseudocompact-section-countably-compact.md)
to the projection, choosing the first added point in each row. $\blacksquare$
