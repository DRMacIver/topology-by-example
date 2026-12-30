/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionSelection

/-!
# Consequences for sequential properties

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X : Type*} [TopologicalSpace X] [MonotonicallyNormalSpace X] [StronglyKCSpace X]

/-- Countable compactness suffices for strict Fréchet selection. -/
theorem strict [CountablyCompactSpace X] : StrictlyFrechetUrysohn X :=
  (selection_of_countablyCompact continuous_id Function.injective_id).1

/-- The same countably compact spaces have property α₁. -/
theorem alphaOne [CountablyCompactSpace X] : Alpha.Space .one X :=
  (selection_of_countablyCompact continuous_id Function.injective_id).2

/-- A compact neighbourhood at every point suffices for strict Fréchet selection. -/
theorem strict_of_local [WeaklyLocallyCompactSpace X] :
    StrictlyFrechetUrysohn X := by
  refine (selection continuous_id Function.injective_id fun x ↦ ?_).1
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨K, hn, hk.isCountablyCompact⟩

/-- A compact neighbourhood at every point also gives property α₁. -/
theorem alphaOne_of_local [WeaklyLocallyCompactSpace X] :
    Alpha.Space .one X := by
  refine (selection continuous_id Function.injective_id fun x ↦ ?_).2
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨K, hn, hk.isCountablyCompact⟩

/-- Compact generation in the subspace sense suffices for sequentiality. -/
theorem sequential [CompactlyCoherentSpace X] : SequentialSpace X :=
  sequential_of_injection continuous_id Function.injective_id

end TopologyByExample.MonotoneContraction
