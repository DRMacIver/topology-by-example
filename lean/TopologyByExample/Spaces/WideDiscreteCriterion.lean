/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteObstruction
public import TopologyByExample.Theorems.CountablyParacompactRelative
public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.TinyBundle045

/-!
# Compactness as a criterion for the D-property of large powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I X : Type} [TopologicalSpace X] [T1Space X]

/-- A noncompact T₁ D-space contains a closed copy of the discrete naturals. -/
theorem closed_nat (hd : VanDouwenDSpace X) (hn : ¬CompactSpace X) :
    ∃ f : ℕ → X, IsClosedEmbedding f :=
  exists_isClosedEmbedding_nat_of_not_countablyCompact fun h ↦
    hn ⟨hd.compact_of_countablyCompact isClosed_univ (isCountablyCompact_univ_iff.mpr h)⟩

/-- For powers at or above the continuum the D-property detects compactness
of the factor. -/
theorem d_iff_compact (hi : 𝔠 ≤ #I) : VanDouwenDSpace (I → X) ↔ CompactSpace X := by
  classical
  refine ⟨fun hd ↦ ?_, fun _ ↦ VanDouwenDSpace.of_compact_t0⟩
  by_contra hn
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  obtain ⟨x⟩ := this
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans hi)
  obtain ⟨i⟩ := ‹Infinite I›.nonempty
  obtain ⟨f, hf⟩ := closed_nat (hd.of_closedEmbedding
    (isClosedEmbedding_update (fun _ : I ↦ x) i)) hn
  exact not_d hf hi hd

end TopologyByExample.WideDiscrete
