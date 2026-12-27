---
name: "The one-point Lindelöf extension and resolvability"
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.resolvable, arg1.resolvable]
  - [~result.resolvable, ~arg1.countable]
  - [~arg1.resolvable, arg1.countable, result.resolvable]
status: lean
lean: TopologyByExample.LindelofExtension.resolvable_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.LindelofExtension.resolvable_iff.mp h).1, fun h ↦ (TopologyByExample.LindelofExtension.resolvable_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.LindelofExtension.resolvable_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
of $X$ is [resolvable](../properties/resolvable.md) if and only if
$X$ is [uncountable](../properties/countable.md) and resolvable.

## Proof

The extra point is isolated precisely when the original space
is countable. An isolated point belongs to every dense
set, precluding two disjoint dense sets. Otherwise the original
space is an open dense subspace. Disjoint dense sets in the
extension restrict to disjoint dense sets in this open subspace,
and dense subsets of the subspace remain dense in the extension. $\blacksquare$
