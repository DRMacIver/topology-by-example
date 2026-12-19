/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# From submetacompactness to subparacompactness in a Gδ space

At a point of order k there is a unique intersection of k distinct cover
members containing the point. Exhaust the union of these intersections by
countably many closed sets to complete the intersections to open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Refinements

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

private theorem refine_finite_order {U V : Set (Set X)} (hv : OpenRefinement U V) (k : ℕ) :
    ∃ W : ℕ → Set (Set X), (∀ m, OpenRefinement U (W m)) ∧
      ∀ x, {v ∈ V | x ∈ v}.Finite → {v ∈ V | x ∈ v}.ncard = k →
        ∃ m, {w ∈ W m | x ∈ w}.Subsingleton := by
  let A := {a : Set X | ∃ S ⊆ V, S.Nonempty ∧ S.Finite ∧ S.ncard = k ∧ a = ⋂₀ S}
  have ho : ∀ a ∈ A, IsOpen a := by
    rintro _ ⟨S, hs, -, hf, -, rfl⟩
    exact hf.isOpen_sInter fun v h ↦ hv.isOpen v (hs h)
  obtain ⟨D, hd, he⟩ := isGδ_iff_eq_iInter_nat.mp
    (GDeltaSpace.out (isOpen_sUnion ho).isClosed_compl)
  let W := fun m ↦ A ∪ ((fun v ↦ v ∩ D m) '' V)
  refine ⟨W, fun m ↦ ⟨?_, ?_, ?_⟩, fun x hf hk ↦ ?_⟩
  · rintro a (ha | ⟨v, h, rfl⟩)
    · exact ho a ha
    · exact (hv.isOpen v h).inter (hd m)
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ ⋃₀ A
    · obtain ⟨a, ha, hx⟩ := mem_sUnion.mp hx
      exact ⟨a, Or.inl ha, hx⟩
    obtain ⟨v, h, hmem⟩ := member hv.cover x
    have hD : x ∈ ⋂ i, D i := he ▸ (show x ∈ (⋃₀ A)ᶜ from hx)
    exact ⟨v ∩ D m, Or.inr ⟨v, h, rfl⟩, hmem, mem_iInter.mp hD m⟩
  · rintro _ (⟨S, hs, ⟨v, h⟩, -, -, rfl⟩ | ⟨v, h, rfl⟩)
    · obtain ⟨u, hu, hsub⟩ := hv.refines v (hs h)
      exact ⟨u, hu, (sInter_subset_of_mem h).trans hsub⟩
    · obtain ⟨u, hu, hsub⟩ := hv.refines v h
      exact ⟨u, hu, inter_subset_left.trans hsub⟩
  · let T := {v ∈ V | x ∈ v}
    obtain ⟨v, h, hx⟩ := member hv.cover x
    have hA : x ∈ ⋃₀ A := mem_sUnion.mpr
      ⟨⋂₀ T, ⟨T, sep_subset .., ⟨v, h, hx⟩, hf, hk, rfl⟩, mem_sInter.mpr fun _ hu ↦ hu.2⟩
    have hm : ∃ m, x ∉ D m := by
      by_contra! hall
      exact (show x ∈ (⋃₀ A)ᶜ by rw [he]; exact mem_iInter.mpr hall) hA
    obtain ⟨m, hm⟩ := hm
    have unique : ∀ w ∈ W m, x ∈ w → w = ⋂₀ T := by
      rintro _ (⟨S, hs, -, -, hc, rfl⟩ | ⟨u, -, rfl⟩) hw
      · have hsub : S ⊆ T := fun s h ↦ ⟨hs h, mem_sInter.mp hw s h⟩
        rw [eq_of_subset_of_ncard_le hsub (hk.trans hc.symm).le hf]
      · exact (hm hw.2).elim
    exact ⟨m, fun a ha b hb ↦ (unique a ha.1 ha.2).trans (unique b hb.1 hb.2).symm⟩

/-- If every closed set is Gδ, submetacompactness implies subparacompactness. -/
theorem subpara_of_gDelta_submeta [h : SubmetacompactSpace X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hfin⟩ := h.refineCover U ho hc
  choose W hw hone using fun n k ↦ refine_finite_order (hv n) k
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  refine ⟨fun i ↦ W (e i).1 (e i).2.1 (e i).2.2, fun i ↦ hw _ _ _, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hfin x
  obtain ⟨m, hm⟩ := hone n _ x hn rfl
  obtain ⟨i, hi⟩ := he (n, {v ∈ V n | x ∈ v}.ncard, m)
  exact ⟨i, by simpa only [hi] using hm⟩

end TopologyByExample.Refinements
