/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedMoore
public import TopologyByExample.Spaces.ThreeSheets

/-!
# A Rothberger space with Gδ points that is not subparacompact

For TBE-OP-11343 take three sheets over Moore's L-space. The base is a
continuous image of the Rothberger sum of the two Moore spaces. Its
perfect normality and T₁ separation give the required Gδ points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThreeSheets

open CoverGames PairedMoore OpenProblems.Solutions.MooreLSpace

private theorem distinct {α β : Ω} (h : α < β) :
    point z (colour false) α ≠ point z (colour false) β := by
  intro he
  have hz : LinearIndependent ℤ z := exists_linearIndependent_omegaOne.choose_spec
  apply nsmul_ne_zero_of_linearIndependent hz α (Nat.succ_ne_zero (colour false α β))
  simpa only [point, ite_eq_left h, lt_self_iff_false, ite_false, Nat.succ_eq_add_one]
    using (congrFun he α).symm

private theorem copy_t1 : T1Space (Copy false) := by
  have he : IsEmbedding (embed z (colour false)) := by
    refine ⟨isInducing_embed _ _, ?_⟩
    rintro ⟨α⟩ ⟨β⟩ h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact (distinct hlt h).elim
    · rfl
    exact (distinct hgt h.symm).elim
  exact he.t1Space

private theorem copy_rothberger : Wins .point .one .sequence (Copy false) := by
  let f : Space → Copy false
    | ⟨false, y⟩ => y
    | ⟨true, _⟩ => ⟨⊥⟩
  have hf : Continuous f := by
    apply continuous_sigma_iff.mpr
    rintro (_ | _)
    · exact continuous_id
    exact continuous_const
  exact PairedMoore.rothberger.rothberger_of_images (fun _ : Unit ↦ f)
    (fun _ ↦ hf) fun y ↦ ⟨(), ⟨false, y⟩, rfl⟩

/-- Three sheets over Moore's L-space give a Rothberger space with Gδ points
that fails subparacompactness. -/
theorem moore_example :
    (∀ x : ThreeSheets (Copy false), IsGδ ({x} : Set (ThreeSheets (Copy false)))) ∧
    Wins .point .one .sequence (ThreeSheets (Copy false)) ∧
    ¬ SubparacompactSpace (ThreeSheets (Copy false)) := by
  obtain ⟨hn, hs, hl⟩ := perfectlyNormal_not_separable_lindelof z (colour false)
    exists_linearIndependent_omegaOne.choose_spec (shifted false) uniformKronecker
  have := copy_t1
  have : Uncountable (Copy false) := not_countable_iff.mp fun h ↦ hs inferInstance
  exact ⟨gdelta_points (fun _ ↦ isClosed_singleton.isGδ),
    rothberger copy_rothberger, not_subparacompactSpace⟩

end TopologyByExample.ThreeSheets
