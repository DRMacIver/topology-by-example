---
name: A small diagonal in the Katětov extension of a discrete space
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, result.small-diagonal]
status: lean
lean: TopologyByExample.KatetovExtension.smallDiagonal
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.smallDiagonal _ _ h
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of any
[discrete](../properties/discrete.md) space has a
[small diagonal](../properties/small-diagonal.md).

## Proof

The extension is [Hausdorff](katetov-extension-t2.md) and has a
[closed discrete remainder](katetov-extension-remainder.md).
Every subset of the original space is clopen there, so
[extends to a clopen set](katetov-extension-countably-many-clopen-sets.md).
Apply the [clopen trace criterion](small-diagonal-clopen-traces.md).
$\blacksquare$
