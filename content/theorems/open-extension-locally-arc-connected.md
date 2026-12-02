---
name: Local arc connectedness of an open extension
kind: transfer
operator: open-extension
clauses:
  - [~arg1.locally-arc-connected, ~result.arc-connected, result.locally-arc-connected]
  - [~result.locally-arc-connected, arg1.locally-arc-connected]
  - [~result.locally-arc-connected, result.arc-connected]
status: lean
lean: TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff
lean_proof: |
  ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mpr ⟨hX, hA⟩,
   fun h ↦ (TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mp h).1,
   fun h ↦ (TopologyByExample.OpenExtension.locallyArcConnectedSpace_iff.mp h).2⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is
[locally arc connected](../properties/locally-arc-connected.md) if and only if
$X$ is locally arc connected and the extension is
[arc connected](../properties/arc-connected.md).

## Proof

*If $X$ is locally arc connected and the extension is arc connected.* At an old
point, an open neighbourhood meets $X$ in an open neighbourhood. It therefore
contains an arc-connected open neighbourhood in $X$, which is also open in the
extension. At the added point, the whole extension is the only open
neighbourhood, and it is arc connected by hypothesis.

*If the extension is locally arc connected.* The original space is an
[open subspace of the extension](open-extension-open-subspace.md), so local
arc connectedness passes to it by restricting its neighbourhood bases. The
added point must have an arc-connected open neighbourhood. Its only open
neighbourhood is the whole extension, so the extension is arc connected.
$\blacksquare$
