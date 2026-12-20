/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Base

/-!
# Compactness and convergence below a Scott chain

Coherence, compact generation and pseudoradiality pass from an arbitrary
space to the space obtained by adding the Scott chain above it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperChain

variable {K : Type} [TopologicalSpace K]

local notation "ι₀" => Point.lower (K := K)
local notation "ι₁" => Point.upper (K := K)

/-- The lower trace of a saturated set is saturated. -/
theorem saturated_lower {A : Set (Point K)} (ha : IsSaturated A) :
    IsSaturated (ι₀ ⁻¹' A) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
    isSaturated_iff_forall_specLE.mp ha _ hx _ (SpecLE.map lowerEmbedding.continuous hxy)

/-- Coherence is preserved even when the original space is not Hausdorff. -/
theorem coherent_of_lower (h : CoherentSpace K) : CoherentSpace (Point K) := by
  refine ⟨fun A B ha sa hb sb ↦ compact_iff.mpr ?_⟩
  rw [preimage_inter]
  exact h.isCompact_inter _ _ (compact_iff.mp ha) (saturated_lower sa)
    (compact_iff.mp hb) (saturated_lower sb)

/-- Compact tests on the two layers together with convergent sequences detect openness. -/
theorem generated_of_lower (h : CompactlyGeneratedSpace K) :
    CompactlyGeneratedSpace (Point K) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  refine ⟨CompactlyGeneratedSpace.isOpen' ?_, CompactlyGeneratedSpace.isOpen' ?_,
    fun x hx y ↦ generalization_of_compact_tests hu (upper_specializes_lower y x) hx⟩
  · intro A _ _ _ g hg
    exact hu _ _ (lowerEmbedding.continuous.comp hg)
  · intro A _ _ _ g hg
    exact hu _ _ (upperEmbedding.continuous.comp hg)

/-- Radial closedness detects both traces, and limits of constant sequences
supply the relation between the two layers. -/
theorem pseudoradial (h : RadialMore.Pseudo K) : RadialMore.Pseudo (Point K) := by
  constructor
  intro A ha
  refine isOpen_compl_iff.mp ⟨?_, ?_, ?_⟩
  · rw [preimage_compl]
    exact (h.out _ (ha.preimage lowerEmbedding.continuous)).isOpen_compl
  · rw [preimage_compl]
    exact (RadialMore.pseudo_seq.out _ (ha.preimage upperEmbedding.continuous)).isOpen_compl
  · intro x hx y hy
    exact hx (ha.mem (I := ℕ) (fun _ ↦ hy)
      (tendsto_const_nhds.mono_right (upper_specializes_lower y x).nhds_le_nhds))

end TopologyByExample.UpperChain
