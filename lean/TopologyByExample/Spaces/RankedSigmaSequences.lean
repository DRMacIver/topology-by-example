/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLabels

/-!
# An ω₁-sequence approaching any closure point for countable supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {I : Type} {F : Set (Set I)}

/-- Countable tests and countable supports allow a convergent sequence
indexed by the countable ordinals. -/
theorem closure_sequence (hs : ∀ S ∈ F, S.Countable)
    {D : Set (Row F)} {x : Row F} (hx : x ∈ closure D) :
    ∃ z : OmegaOne → Row F, (∀ r, z r ∈ D) ∧ Tendsto z atTop (𝓝 x) := by
  have select (S : Set I) (h : S.Countable) :
      ∃ y ∈ D, Agree y.val x.val (S ∪ x.val) := by
    obtain ⟨y, hy, hd⟩ := mem_closure_iff.mp hx _
      (box_clopen x (h.union (hs _ x.mem))).isOpen mem_box
    exact ⟨y, hd, hy⟩
  have : Nonempty (Row F) := ⟨x⟩
  choose! y hy ha using select
  let f (S : Set I) := (y S).val
  have hstage (r : OmegaOne) : (stage f r).Countable := by
    induction r using WellFoundedLT.induction with
    | ind r ih =>
      have : Countable (Iio r) := (OmegaOne.countable_Iio r).to_subtype
      rw [stage_eq]
      exact (countable_iUnion fun s : Iio r ↦ ih s.val s.property).union (hs _ (y _).mem)
  have hbefore (r : OmegaOne) : (before f r).Countable := by
    have : Countable (Iio r) := (OmegaOne.countable_Iio r).to_subtype
    exact countable_iUnion fun s : Iio r ↦ hstage s.val
  let M := ⋃ r : OmegaOne, stage f r
  refine ⟨fun r ↦ y (before f r), fun r ↦ hy _ (hbefore r), ?_⟩
  apply tendsto_def.mpr
  intro V hv
  obtain ⟨K, hk, ht⟩ := basic hv
  have : Countable (K ∩ M : Set I) := (hk.mono inter_subset_left).to_subtype
  obtain ⟨r, hr⟩ := stage_capture (f := f) (K := K ∩ M) (R := OmegaOne)
    inter_subset_right bound_countable
  filter_upwards [eventually_ge_atTop r] with t h
  have hsub : before f r ⊆ before f t :=
    iUnion_subset fun s ↦ stage_prior (s.property.trans_le h)
  refine ht (show y (before f t) ∈ box x K from ?_)
  intro i hi
  have hag := ha _ (hbefore t)
  refine ⟨fun hyi ↦ ?_, fun hxi ↦ (hag i (Or.inr hxi)).mpr hxi⟩
  have him : i ∈ M := mem_iUnion.mpr ⟨t, by rw [stage_eq]; exact Or.inr hyi⟩
  exact (hag i (Or.inl (hsub (hr ⟨hi, him⟩)))).mp hyi

end TopologyByExample.RankedSigma
