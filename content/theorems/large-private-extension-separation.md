---
name: Separation of points in large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
status: lean
lean: TopologyByExample.LargePrivateExtension.t2
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LargePrivateExtension.t1,
  fun _ ↦ TopologyByExample.LargePrivateExtension.t2⟩
---
## Statement

The [large private extension](../operators/large-private-extension.md)
preserves both [$T_1$](../properties/t1.md) and
[Hausdorff](../properties/t2.md) separation.

## Proof

If $X$ is $T_1$, singletons in $i(X)$ are closed in the extension
since the original copy is closed. Every leaf is a clopen singleton.
This also separates a leaf from any other point by disjoint open
neighbourhoods. When $X$ is Hausdorff, disjoint open neighbourhoods
of two distinct original points can be pulled back along $\pi$.
$\blacksquare$
