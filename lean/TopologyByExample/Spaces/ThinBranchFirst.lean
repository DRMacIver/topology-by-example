/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchCofinality
public import TopologyByExample.Spaces.ThinBranchPaths
public import TopologyByExample.Spaces.RankedPUltra
public import TopologyByExample.Theorems.Collectionwise

/-!
# A nested choice of tests on the first uncountable alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

theorem initial_tests (hi : #I = ℵ₁) :
    ∃ C : OmegaOne → Set (Node I), Monotone C ∧ Tests (range C) := by
  obtain ⟨e⟩ := Cardinal.eq.mp (omega_card.trans ((node_size I).trans hi).symm)
  refine ⟨fun a ↦ e '' Iic a, fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h),
    forall_mem_range.mpr fun a ↦ (OmegaOne.countable_Iic a).image e, fun K hk ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hk.image e.symm)
  exact ⟨_, mem_range_self a, fun i h ↦
    ⟨e.symm i, ha (mem_image_of_mem e.symm h), e.apply_symm_apply i⟩⟩

theorem width_first (hi : #I = ℵ₁) : width I = ℵ₁ := by
  obtain ⟨_, _, hc⟩ := initial_tests hi
  exact le_antisymm (hc.le.trans (mk_range_le.trans omega_card.le))
    (hi.symm.trans_le (width_lower I))

theorem monotone (hi : #I = ℵ₁) : MonotonicallyNormalSpace (Space B) := by
  obtain ⟨C, hm, hc⟩ := initial_tests hi
  have h (x : Space B) (U : Set (Space B)) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ a, box x (C a) ⊆ U := by
    obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds hx)
    obtain ⟨_, ⟨a, rfl⟩, he⟩ := hc.2 K hk
    exact ⟨a, fun y hy ↦ hs (Agree.mono hy he)⟩
  choose! a ha using h
  constructor
  refine ⟨fun x U ↦ box x (C (a x U)), fun x U _ _ ↦
    ⟨(box_clopen x (hc.1 _ (mem_range_self _))).isOpen, mem_box⟩, ?_⟩
  rintro x U hu hx y V hv hy ⟨z, hx', hy'⟩
  rcases le_total (a x U) (a y V) with h | h
  · exact Or.inr (ha x U hu hx ((Agree.mono hy' (hm h)).symm.trans hx'))
  exact Or.inl (ha y V hv hy ((Agree.mono hx' (hm h)).symm.trans hy'))

theorem thin_size_first (hi : #I = ℵ₁) (h : Thin B) : #B ≤ #I :=
  h.le_width.trans_eq ((width_first hi).trans hi.symm)

end TopologyByExample.ThinBranch
