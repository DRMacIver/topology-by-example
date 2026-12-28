/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AlphaSeparation
public import TopologyByExample.Spaces.CountableComplementExtension
import TopologyByExample.Theorems.TinyBundle031
import TopologyByExample.Theorems.SparseTwin044

/-!
# Refining the countable complement extension

Open supersets of tails of the rationals still have dense interior in
the countable complement extension, even after refinement. Thus the
refinement fails countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.AlphaCountableComplement

open NowhereDenseRefinement CountableComplementExtension

/-- The α-topology of the countable complement extension of the line. -/
abbrev Space := NowhereDenseRefinement CountableComplementExtension

private theorem dense_of_tail (n : ℕ) {W : Set CountableComplementExtension}
    (hw : IsOpen W) (hs : rationalTail n ⊆ W) : Dense W := by
  obtain ⟨U, hu, A, ha, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hw
  have hd : Dense U := (dense_image_rationalTail n).mono (by
    rintro _ ⟨x, hx, rfl⟩
    exact (hs hx).1)
  refine dense_iff_inter_open.mpr fun V hv ⟨x, hx⟩ ↦ ?_
  obtain ⟨Z, hz, B, hb, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hv
  obtain ⟨y, hyz, hyu⟩ := hd.inter_open_nonempty Z hz ⟨toReal x, hx.1⟩
  obtain ⟨z, ⟨hzz, hzu⟩, hzab⟩ := ((ha.union hb).dense_compl ℝ).inter_open_nonempty
    (Z ∩ U) (hz.inter hu) ⟨y, hyz, hyu⟩
  exact ⟨toReal.symm z, ⟨hzz, fun h ↦ hzab (.inr h)⟩, hzu, fun h ↦ hzab (.inl h)⟩

/-- The Baire obstruction persists after the refinement. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  let : BaireSpace CountableComplementExtension := CountableComplementExtension.baireSpace
  apply not_countablyMetacompactSpace_of_dense_interiors
    (forget (X := CountableComplementExtension)).symm (fun n ↦ forget ⁻¹' rationalTail n)
    (fun n ↦ (isClosed_rationalTail n).preimage continuous_forget)
    (fun _ _ h ↦ preimage_mono (antitone_rationalTail h))
    (by rw [← preimage_iInter, iInter_rationalTail, preimage_empty])
  intro n W hw hs
  let A := forget.symm ⁻¹' W
  have hsub := subset_interior_closure (A := A) hw
  have ht : rationalTail n ⊆ A := fun x hx ↦ hs (a := forget.symm x) hx
  have hd := dense_of_tail n isOpen_interior (ht.trans hsub)
  exact fun x ↦ closure_minimal interior_subset isClosed_closure (hd x)

end TopologyByExample.AlphaCountableComplement
