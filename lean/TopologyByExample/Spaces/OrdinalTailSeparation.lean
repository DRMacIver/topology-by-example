/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailWidth
public import TopologyByExample.Spaces.ThinBranchFirst

/-!
# Complete and monotone normality at the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

theorem disjoint_singles {S T : Set (active I)} (h : Disjoint S T) :
    Disjoint (closure (single '' S)) (single '' T) := by
  apply Set.disjoint_left.mpr
  rintro _ hx ⟨i, hi, rfl⟩
  obtain ⟨_, hy, j, hj, rfl⟩ := mem_closure_iff.mp hx _ (test_clopen (addr i)).isOpen
    (mem_singleton _)
  exact Set.disjoint_left.mp h hj (addr_injective (show addr i = addr j from hy) ▸ hi)

theorem not_complete (h : ℵ₁ < #I) : ¬CompletelyNormalSpace (Space I) := by
  have : Infinite I := infinite_iff.mpr (aleph0_lt_aleph_one.trans h).le
  have hi := h.trans_eq (active_card I).symm
  obtain ⟨T, _, he⟩ := le_mk_iff_exists_subset.mp
    (hi.le.trans_eq (mk_univ (α := active I)).symm)
  intro hn
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_singles disjoint_compl_right (S := T))
      (disjoint_singles disjoint_compl_left).symm)
  choose K hk hs using fun t : T ↦ basic (hu.mem_nhds (ha (mem_image_of_mem single t.property)))
  have hc : #(⋃ t, K t) ≤ ℵ₁ := (mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le he.le (ciSup_le' fun t ↦
      (hk t).le_aleph0.trans aleph0_lt_aleph_one.le))
  let M := addr '' T ∪ ⋃ t, K t
  have hm : #M ≤ ℵ₁ := (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans he.le) hc).trans_eq (add_eq_self aleph0_lt_aleph_one.le))
  have hh : ¬range (addr (I := I)) ⊆ M := fun ht ↦
    hi.not_ge ((mk_range_eq _ addr_injective).symm.trans_le ((mk_le_mk_of_subset ht).trans hm))
  obtain ⟨_, ⟨v, rfl⟩, hv'⟩ := Set.not_subset.mp hh
  have hvT : v ∈ Tᶜ := fun hg ↦ hv' (Or.inl (mem_image_of_mem _ hg))
  obtain ⟨L, hl, hl'⟩ := basic (hv.mem_nhds (hb (mem_image_of_mem single hvT)))
  have hx : ¬addr '' T ⊆ L := fun ho ↦ aleph0_lt_aleph_one.not_ge
    ((he.symm.trans (mk_image_eq addr_injective).symm).trans_le
      ((mk_le_mk_of_subset ho).trans hl.le_aleph0))
  obtain ⟨_, ⟨u, huT, rfl⟩, huL⟩ := Set.not_subset.mp hx
  have hy := flipped
    (show addr v ∉ K ⟨u, huT⟩ from fun e ↦ hv' (Or.inr (mem_iUnion.mpr ⟨_, e⟩))) (single u)
  have hh' := flipped huL (single v)
  rw [mul_comm] at hh'
  exact Set.disjoint_left.mp hd (hs ⟨u, huT⟩ hy) (hl' hh')

omit [WellFoundedLT I] in
theorem monotone [Uncountable I] (hi : #I = ℵ₁) : MonotonicallyNormalSpace (Space I) := by
  obtain ⟨e⟩ := Cardinal.eq.mp ((node_size I).trans (withTop_card I).symm)
  obtain ⟨C, hm, hc⟩ := initial_tests hi
  have h (x : Space I) (U : Set (Space I)) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ a, box x (e '' C a) ⊆ U := by
    obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds hx)
    obtain ⟨_, ⟨a, rfl⟩, he⟩ := hc.2 _ (hk.image e.symm)
    exact ⟨a, fun y hy ↦ hs (Agree.mono hy (fun i hi ↦
      ⟨_, he (mem_image_of_mem e.symm hi), e.apply_symm_apply i⟩))⟩
  choose! a ha using h
  constructor
  refine ⟨fun x U ↦ box x (e '' C (a x U)), fun x U _ _ ↦
    ⟨(box_clopen x ((hc.1 _ (mem_range_self _)).image _)).isOpen, mem_box⟩, ?_⟩
  rintro x U hu hx y V hv hy ⟨z, hx', hy'⟩
  rcases le_total (a x U) (a y V) with h | h
  · exact Or.inr (ha x U hu hx ((Agree.mono hy' (image_mono (hm h))).symm.trans hx'))
  exact Or.inl (ha y V hv hy ((Agree.mono hx' (image_mono (hm h))).symm.trans hy'))

end TopologyByExample.OrdinalTail
