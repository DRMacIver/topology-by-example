---
name: "The one-point compactification and ω-resolvability"
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.omega-resolvable, arg1.omega-resolvable]
  - [~result.omega-resolvable, ~arg1.compact]
  - [~arg1.omega-resolvable, arg1.compact, result.omega-resolvable]
status: lean
lean: TopologyByExample.OmegaResolvableSpace.onePoint_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.OmegaResolvableSpace.onePoint_iff.mp h).1, fun h ↦ (TopologyByExample.OmegaResolvableSpace.onePoint_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.OmegaResolvableSpace.onePoint_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if
$X$ is [noncompact](../properties/compact.md) and ω-resolvable.

## Proof

The point at infinity is isolated precisely when the original
space is compact. An isolated point belongs to every dense
set, precluding two disjoint dense sets. Otherwise the original
space is an open dense subspace. Disjoint dense sets in the
extension restrict to disjoint dense sets in this open subspace,
and dense subsets of the subspace remain dense in the extension. $\blacksquare$
