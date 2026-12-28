---
name: Dowker spaces have Dowker large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.dowker, result.dowker]
status: lean
lean: TopologyByExample.LargePrivateExtension.dowker
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LargePrivateExtension.countablyParacompact,
  TopologyByExample.LargePrivateExtension.dowker⟩
---
## Statement

If the [large private extension](../operators/large-private-extension.md)
of $X$ is [countably paracompact](../properties/countably-paracompact.md),
then so is $X$. If $X$ is [Dowker](../properties/dowker.md), then so
is its large private extension.

## Proof

Countable paracompactness passes to the
[closed subspace](closed-subspace-countably-paracompact.md) $i(X)$.
Thus the extension of a Dowker space fails countable paracompactness,
while retaining [normality](large-private-extension-normal.md)
and [Hausdorff separation](large-private-extension-separation.md).
$\blacksquare$
