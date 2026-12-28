---
name: The Katětov extension of a Hausdorff space is H-closed
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t2, result.h-closed]
status: lean
lean: TopologyByExample.KatetovExtension.hClosed
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.hClosed _ _ h
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), its
[Katětov extension](../operators/katetov-extension.md) is
[H-closed](../properties/h-closed.md).

## Proof

The extension is [Hausdorff](katetov-extension-t2.md) and
[quasi-H-closed](katetov-extension-quasi-h-closed.md).
$\blacksquare$
