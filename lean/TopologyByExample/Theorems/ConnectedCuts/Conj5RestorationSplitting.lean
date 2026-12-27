/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationNormalization

/-!
# Splitting a connected space at its dispersion point

A nontrivial connected T₁ space with a dispersion point is the union of
two nontrivial connected subsets meeting only at that point. The separation
helpers are adapted from `Theorems.CompactBiconnectedObstructions`.

This file was written by Codex (OpenAI's AI model), adapting helpers written
by Gemini (Google's AI model), working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Restoration

variable {X : Type*} [TopologicalSpace X]

private def SeparatedPair (a b : Set X) : Prop :=
  Disjoint a (closure b) ∧ Disjoint b (closure a)

private theorem exists_separatedPair {s : Set X} (hs : ¬IsPreconnected s) :
    ∃ a b, a.Nonempty ∧ b.Nonempty ∧ a ∪ b = s ∧ SeparatedPair a b := by
  rw [isPreconnected_iff_subset_of_disjoint_closed] at hs
  push Not at hs
  obtain ⟨u, v, hu, hv, hcov, hd, hnu, hnv⟩ := hs
  obtain ⟨x, hxs, hxv⟩ := Set.not_subset.mp hnv
  obtain ⟨y, hys, hyu⟩ := Set.not_subset.mp hnu
  have hdis {z : X} (hz : z ∈ s) (hzu : z ∈ u) (hzv : z ∈ v) : False := by
    have h : z ∈ s ∩ (u ∩ v) := ⟨hz, hzu, hzv⟩
    rwa [hd] at h
  refine ⟨s ∩ u, s ∩ v, ⟨x, hxs, (hcov hxs).resolve_right hxv⟩,
    ⟨y, hys, (hcov hys).resolve_left hyu⟩, by grind, ?_, ?_⟩
  · exact Set.disjoint_left.mpr fun _ ha hb ↦
      hdis ha.1 ha.2 (closure_minimal inter_subset_right hv hb)
  · exact Set.disjoint_left.mpr fun _ hb ha ↦
      hdis hb.1 (closure_minimal inter_subset_right hu ha) hb.2

private theorem subset_left_or_right_of_separatedPair {s a b : Set X} (hs : IsPreconnected s)
    (hcov : s ⊆ a ∪ b) (hd : SeparatedPair a b) : s ⊆ a ∨ s ⊆ b := by
  have ha := Set.disjoint_left.mp hd.1
  have hb := Set.disjoint_left.mp hd.2
  have hc : s ⊆ closure a ∪ closure b :=
    hcov.trans (union_subset_union subset_closure subset_closure)
  have hi : s ∩ (closure a ∩ closure b) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x ⟨hx, hxa, hxb⟩
    exact (hcov hx).elim (fun h ↦ ha h hxb) (fun h ↦ hb h hxa)
  exact (isPreconnected_iff_subset_of_disjoint_closed.mp hs _ _ isClosed_closure
    isClosed_closure hc hi).imp
    (fun h _ hx ↦ (hcov hx).resolve_right (fun hs' ↦ hb hs' (h hx)))
    (fun h _ hx ↦ (hcov hx).resolve_left (fun hs' ↦ ha hs' (h hx)))

private theorem isPreconnected_insert_of_separatedPair [PreconnectedSpace X] {p : X} {a b : Set X}
    (hc : a ∪ b = {p}ᶜ) (hd : SeparatedPair a b) : IsPreconnected (insert p b) := by
  by_contra hn
  obtain ⟨c, d, hcn, hdn, hcd, hsep⟩ := exists_separatedPair hn
  have contra {c d : Set X} (hcn : c.Nonempty) (hdn : d.Nonempty) (hcd : c ∪ d = insert p b)
      (hsep : SeparatedPair c d) (hpc : p ∈ c) : False := by
    have hdb : d ⊆ b := by
      intro x hx
      have hxb : x ∈ insert p b := hcd ▸ Or.inr hx
      exact hxb.resolve_left fun hxp ↦
        Set.disjoint_left.mp hsep.1 (hxp ▸ hpc) (subset_closure hx)
    have hse : SeparatedPair (a ∪ c) d := by
      constructor
      · exact disjoint_union_left.mpr ⟨hd.1.mono_right (closure_mono hdb), hsep.1⟩
      · rw [closure_union]
        exact disjoint_union_right.mpr ⟨hd.2.mono_left hdb, hsep.2⟩
    have hall : (univ : Set X) ⊆ (a ∪ c) ∪ d := by
      intro x _
      by_cases hxp : x = p
      · exact Or.inl (Or.inr (hxp ▸ hpc))
      have hab : x ∈ a ∪ b := hc.symm ▸ hxp
      rcases hab with ha | hb
      · exact Or.inl (Or.inl ha)
      · have hcd' : x ∈ c ∪ d := hcd.symm ▸ Or.inr hb
        exact hcd'.imp_left Or.inr
    rcases subset_left_or_right_of_separatedPair isPreconnected_univ hall hse with hl | hr
    · obtain ⟨x, hx⟩ := hdn
      exact Set.disjoint_left.mp hse.1 (hl trivial) (subset_closure hx)
    · obtain ⟨x, hx⟩ := hcn
      exact Set.disjoint_left.mp hse.1 (Or.inr hx) (subset_closure (hr trivial))
  have hpcd : p ∈ c ∪ d := hcd.symm ▸ mem_insert p b
  rcases hpcd with hpc | hpd
  · exact contra hcn hdn hcd hsep hpc
  · exact contra hdn hcn ((union_comm d c).trans hcd) ⟨hsep.2, hsep.1⟩ hpd

/-- A dispersion point splits a connected T₁ space into two nontrivial connected arms. -/
theorem exists_preconnected_pair_inter_singleton [T1Space X] [Nontrivial X]
    [PreconnectedSpace X] {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    ∃ A B : Set X, A.Nontrivial ∧ B.Nontrivial ∧ IsPreconnected A ∧ IsPreconnected B ∧
      A ∩ B = {p} := by
  let : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hnon : ({p}ᶜ : Set X).Nontrivial := (finite_singleton p).infinite_compl.nontrivial
  have hnc : ¬IsPreconnected ({p}ᶜ : Set X) :=
    fun h ↦ hnon.not_subsingleton (hp _ subset_rfl h)
  obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_separatedPair hnc
  have hpa : p ∉ a := fun h ↦ (show p ∈ ({p}ᶜ : Set X) from hab ▸ Or.inl h) rfl
  have hpb : p ∉ b := fun h ↦ (show p ∈ ({p}ᶜ : Set X) from hab ▸ Or.inr h) rfl
  have nontrivial_insert {s : Set X} (hs : s.Nonempty) (hps : p ∉ s) :
      (insert p s).Nontrivial := by
    obtain ⟨x, hx⟩ := hs
    exact ⟨p, mem_insert _ _, x, mem_insert_of_mem _ hx, fun h ↦ hps (h ▸ hx)⟩
  refine ⟨insert p a, insert p b, nontrivial_insert han hpa, nontrivial_insert hbn hpb,
    isPreconnected_insert_of_separatedPair ((union_comm b a).trans hab) ⟨hsep.2, hsep.1⟩,
    isPreconnected_insert_of_separatedPair hab hsep, ?_⟩
  ext x
  constructor
  · rintro ⟨hx | hx, hy | hy⟩
    · exact hx
    · exact hx
    · exact hy
    · exact False.elim (disjoint_left.mp hsep.1 hx (subset_closure hy))
  · intro h
    exact ⟨Or.inl h, Or.inl h⟩

/-- The two arms of a connected subspace, expressed in the ambient space. -/
theorem exists_preconnected_pair_in_of_hasDispersionPoint [T1Space X]
    {C : Set X} (hCc : IsPreconnected C) (hCn : C.Nontrivial) (hCd : HasDispersionPoint C) :
    ∃ p ∈ C, ∃ A B : Set X, A ⊆ C ∧ B ⊆ C ∧ A.Nontrivial ∧ B.Nontrivial ∧
      IsPreconnected A ∧ IsPreconnected B ∧ A ∩ B = {p} := by
  let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
  let : Nontrivial C := hCn.coe_sort
  obtain ⟨p, hp⟩ := hCd.exists_point
  obtain ⟨A, B, hAn, hBn, hAc, hBc, hAB⟩ := exists_preconnected_pair_inter_singleton hp
  refine ⟨p.val, p.property, Subtype.val '' A, Subtype.val '' B,
    ?_, ?_, hAn.image Subtype.val_injective, hBn.image Subtype.val_injective,
    hAc.image _ continuous_subtypeVal.continuousOn,
    hBc.image _ continuous_subtypeVal.continuousOn, ?_⟩
  · exact image_subset_iff.mpr fun x _ ↦ x.property
  · exact image_subset_iff.mpr fun x _ ↦ x.property
  · rw [← image_inter Subtype.val_injective, hAB, image_singleton]

end TopologyByExample.Conj5Restoration
