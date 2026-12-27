/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionRefinements
public import TopologyByExample.Spaces.ThinDeletionMetacompact

/-!
# Subparacompactness at the full bound

Select countably many open sets whose original parts cover the
space. Obtain order one on the chosen sets and on the exceptional
closed discrete sets separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem patch_refinements [GDeltaSpace (Space X κ)] {U : Set (Set (Space X κ))}
    (ho : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = Set.univ) {A : Set (Space X κ)} (ha : A ∈ U)
    {V E : Set X} (he : E ∈ ideal X κ) (hA : A = toBase ⁻¹' (V \ E)) :
    ∃ R : ℕ → Set (Set (Space X κ)), (∀ n, OpenRefinement U (R n)) ∧
      ∀ x, toBase x ∈ V → ∃ n, {B ∈ R n | x ∈ B}.Subsingleton := by
  have hd (S : Set (Space X κ)) (hs : S ⊆ toBase ⁻¹' E) : IsClosed S := by
    have h := isClosed_of_mem (mem_mono he (image_subset_iff.mpr hs))
    rwa [preimage_image_eq _ toBase.injective] at h
  obtain ⟨R, hr, hx⟩ := order_one_open ho hc ha
  obtain ⟨Q, hq, hy⟩ := order_one_deleted ho hc hd
  refine ⟨(fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set (Space X κ))) n Q R), ?_, fun x hv ↦ ?_⟩
  · rintro (_ | n)
    · exact hq
    exact hr n
  · by_cases hn : toBase x ∈ E
    · exact ⟨0, hy x hn⟩
    obtain ⟨n, h⟩ := hx x (hA.ge ⟨hv, hn⟩)
    exact ⟨n + 1, h⟩

theorem subpara [HereditarilyLindelofSpace X] [GDeltaSpace (Space X κ)] :
    SubparacompactSpace (Space X κ) := by
  constructor
  intro U ho hc
  by_cases h : Nonempty (Space X κ)
  · choose V E hv he hA using fun A : U ↦ represent (ho _ A.property)
    choose R hr hx using fun A : U ↦
      patch_refinements ho hc A.property (he A) (hA A)
    obtain ⟨J, hj, heq⟩ := eq_open_union_countable V hv
    have hcover (x : Space X κ) : ∃ j : J, toBase x ∈ V j.val := by
      obtain ⟨A, ha, hxa⟩ := Refinements.member hc x
      have hm : toBase x ∈ ⋃ i, V i := mem_iUnion.mpr
        ⟨⟨A, ha⟩, ((hA ⟨A, ha⟩).le hxa).1⟩
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (heq.ge hm)
      exact ⟨⟨i, hi⟩, hx⟩
    have : Nonempty J := (hcover h.some).nonempty
    have := hj.to_subtype
    obtain ⟨e, hsur⟩ := exists_surjective_nat (J × ℕ)
    refine ⟨fun n ↦ R (e n).1.val (e n).2, fun n ↦ hr _ _, fun x ↦ ?_⟩
    obtain ⟨j, hj⟩ := hcover x
    obtain ⟨n, hn⟩ := hx _ x hj
    obtain ⟨k, hk⟩ := hsur (j, n)
    exact ⟨k, by simpa only [hk] using hn⟩
  exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun V hv ↦ ⟨V, hv, Subset.rfl⟩⟩,
    fun x ↦ (h ⟨x⟩).elim⟩

theorem subpara_full [PolishSpace X] [Uncountable X] (h : 𝔠 ≤ κ) :
    SubparacompactSpace (Space X κ) :=
  have := (gdelta_bound (X := X)).mpr h
  subpara

end TopologyByExample.ThinDeletion
