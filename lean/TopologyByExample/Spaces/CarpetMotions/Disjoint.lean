/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Generated
public import Mathlib.Data.Fintype.EquivFin

/-!
# Independent changes with disjoint supports

Finite families of supported changes can be combined so that the result agrees with
each of them throughout its own region. We also select disjoint thin transverse strips
avoiding a finite set of forbidden coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

variable {ι : Type} [Finite ι]

private theorem select (T : ι → Set ℝ) (ht : ∀ i, (T i).Infinite) (s : Finset ι) :
    ∃ f : ι → ℝ, (∀ i ∈ s, f i ∈ T i) ∧ Set.InjOn f ↑s := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨fun _ ↦ 0, by simp, by simp⟩
  | @insert i s hi ih =>
    obtain ⟨f, hf, hf'⟩ := ih
    obtain ⟨r, hr, hr'⟩ := (ht i).exists_notMem_finite (finite_range f)
    have hne (j : ι) : r ≠ f j := fun h ↦ hr' ⟨j, h.symm⟩
    refine ⟨fun j ↦ if j = i then r else f j, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · simpa using hr
      · have hji : j ≠ i := by rintro rfl; contradiction
        simpa [hji] using hf j hj
    · intro j hj k hk h
      by_cases hji : j = i
      · by_cases hki : k = i
        · exact hji.trans hki.symm
        · exact (hne k (by simpa [hji, hki] using h)).elim
      by_cases hki : k = i
      · exact (hne j (by simpa [hji, hki] using h.symm)).elim
      exact hf' (Finset.mem_insert.mp hj |>.resolve_left hji)
        (Finset.mem_insert.mp hk |>.resolve_left hki) (by simpa [hji, hki] using h)

/-- Select distinct points avoiding a finite set and disjoint neighbourhoods about
the selected points, also avoiding that set. -/
theorem strips (T : ι → Set ℝ) (ht : ∀ i, (T i).Infinite) {S : Set ℝ} (hs : S.Finite) :
    ∃ W : ι → Set ℝ, (∀ i, ∃ u ∈ T i, W i ∈ 𝓝 u) ∧
      (∀ i j, i ≠ j → Disjoint (W i) (W j)) ∧ ∀ i, Disjoint (W i) S := by
  let := Fintype.ofFinite ι
  obtain ⟨f, hf, hf'⟩ := select (fun i ↦ T i \ S) (fun i ↦ (ht i).sdiff hs) Finset.univ
  obtain ⟨V, hv, hv'⟩ := (finite_range f).t2_separation
  refine ⟨fun i ↦ V (f i) \ S, ?_, ?_, fun _ ↦ disjoint_sdiff_left⟩
  · intro i
    obtain ⟨h, h'⟩ := hf i (Finset.mem_univ _)
    exact ⟨f i, h, ((hv _).2.sdiff hs.isClosed).mem_nhds ⟨(hv _).1, h'⟩⟩
  · intro i j h
    have hn : f i ≠ f j := fun e ↦ h (hf' (Finset.mem_univ _) (Finset.mem_univ _) e)
    exact (hv' (mem_range_self _) (mem_range_self _) hn).mono sdiff_subset sdiff_subset

omit [Finite ι] in
private theorem combine (G : Changes P) (W : ι → Set P)
    (hw : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (g : ι → P ≃ₜ P) (hg : ∀ i, G.accepts (g i)) (hs : ∀ i, Supported (W i) (g i))
    (s : Finset ι) :
    ∃ k : P ≃ₜ P, G.accepts k ∧ (∀ i ∈ s, EqOn k (g i) (W i)) ∧
      ∀ x, (∀ i ∈ s, x ∉ W i) → k x = x := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨Homeomorph.refl P, G.refl, by simp, fun _ _ ↦ rfl⟩
  | @insert i s hi ih =>
    obtain ⟨k, hk, h₁, h₂⟩ := ih
    have hn (j) (hj : j ∈ s) : Disjoint (W i) (W j) :=
      hw _ _ (by rintro rfl; contradiction)
    refine ⟨(g i).trans k, G.trans (hg i) hk, ?_, ?_⟩
    · intro j hj x hx
      change k (g i x) = g j x
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact h₂ _ fun j hj ↦ disjoint_left.mp (hn j hj) ((hs _).maps hx)
      · rw [hs i x (disjoint_right.mp (hn j hj') hx)]
        exact h₁ j hj' hx
    · intro x hx
      change k (g i x) = x
      rw [hs i x (hx i (Finset.mem_insert_self _ _))]
      exact h₂ _ fun j hj ↦ hx j (Finset.mem_insert_of_mem hj)

/-- Combine finitely many changes with disjoint supports. Every point experiences
at most one change. -/
theorem combine_disjoint (G : Changes P) (W : ι → Set P)
    (hw : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (g : ι → P ≃ₜ P) (hg : ∀ i, G.accepts (g i)) (hs : ∀ i, Supported (W i) (g i)) :
    ∃ k : P ≃ₜ P, G.accepts k ∧ (∀ i, EqOn k (g i) (W i)) ∧
      ∀ x, k x = x ∨ ∃ i, x ∈ W i ∧ k x = g i x := by
  let := Fintype.ofFinite ι
  obtain ⟨k, hk, h₁, h₂⟩ := combine G W hw g hg hs Finset.univ
  refine ⟨k, hk, fun i ↦ h₁ i (Finset.mem_univ _), fun x ↦ ?_⟩
  by_cases h : ∃ i, x ∈ W i
  · obtain ⟨i, hi⟩ := h
    exact Or.inr ⟨i, hi, h₁ i (Finset.mem_univ _) hi⟩
  exact Or.inl (h₂ x fun i _ hi ↦ h ⟨i, hi⟩)

end TopologyByExample.CarpetMotions
