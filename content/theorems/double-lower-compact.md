---
name: Compactness of double lower Vietoris extensions
kind: transfer
operator: double-lower
clauses:
  - [~arg1.compact, result.compact]
status: lean
lean: TopologyByExample.DoubleLower.compact
lean_proof: 'fun h ↦ @TopologyByExample.DoubleLower.compact X _ h'
---
## Statement

The [double lower Vietoris extension](../operators/double-lower.md)
of a compact space is compact.

## Proof

The base is compact by hypothesis. Each sheet is compact by
[compactness of the finite lower hyperspace](finite-lower-compact.md)
and [preservation under private extension](private-extension-compact.md).
The three compact subspaces cover the whole space. $\blacksquare$
