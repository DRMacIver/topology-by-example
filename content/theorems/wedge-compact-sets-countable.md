---
name: Countable compact subsets in a closed-point wedge
kind: transfer
operator: wedge
lean_universe: shared
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.compact-sets-countable, ~arg2.compact-sets-countable, result.compact-sets-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact-sets-countable, arg1.compact-sets-countable]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.compact-sets-countable, arg2.compact-sets-countable]
status: lean
lean: TopologyByExample.Factors.ClosedCover.compactSetsCountable_iff
lean_proof: >-
  ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).compactSetsCountable_iff.mpr ⟨hx, hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).compactSetsCountable_iff.mp h).1,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).compactSetsCountable_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
Every compact subset of the [closed-point wedge](../operators/wedge.md)
$X\vee Y$ is [countable](../properties/compact-sets-countable.md)
if and only if the same holds in both $X$ and $Y$.

## Proof

The inclusions take compact sets to compact sets and are injective.
Conversely, the two summands are closed, so a compact subset of the
wedge meets each in a compact set. If both intersections are countable,
so is their union. $\blacksquare$
