/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiHomeomorph
public import TopologyByExample.Theorems.BanachCK.DualPower
public import TopologyByExample.Theorems.BanachCK.PsiMany
import Mathlib.Analysis.Real.Cardinality

/-!
# Bi-Lipschitz equivalent function spaces with isometric duals

Equally large almost disjoint families give function spaces with the same
Lipschitz type and the same dual up to linear isometry. These comparisons
also hold between arbitrary nonzero finite powers. At the continuum this
gives two to the continuum many pairwise non-isomorphic function spaces
that are indistinguishable by both comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.PsiSpace

open Banach BanachCK

variable {A B : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
  (hb : CardinalCharacteristics.IsAlmostDisjointFamily B)

include ha hb in
/-- Two comparisons valid for every pair of almost disjoint families of the same size. -/
theorem compare_onePoint (h : #A = #B) :
    let E := C(OnePoint (PsiSpace A), ℝ)
    let F := C(OnePoint (PsiSpace B), ℝ)
    BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  exact ⟨biLipschitzEquivalent_onePoint ha hb h,
    ⟨dualReindex (Cardinal.eq.mp (mk_onePoint_eq h)).some⟩⟩

include ha hb in
/-- The same comparisons hold between any nonempty finite powers. -/
theorem compare_onePoint_powers (h : #A = #B) (I J : Type*) [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] :
    let E := I → C(OnePoint (PsiSpace A), ℝ)
    let F := J → C(OnePoint (PsiSpace B), ℝ)
    BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  have := infinite_onePoint A
  have := infinite_onePoint B
  obtain ⟨he, ⟨hd⟩⟩ := compare_onePoint ha hb h
  exact ⟨((biLipschitzEquivalent_onePoint_power ha I).trans he).trans
    (biLipschitzEquivalent_onePoint_power hb J).symm,
    ⟨((dualPowerEquiv I _ ℝ).trans hd).trans (dualPowerEquiv J _ ℝ).symm⟩⟩

/-- A family of size two to the κ with pairwise distinct linear types but
common Lipschitz type and linearly isometric duals. -/
theorem exists_pairwise_comparisons {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (hc : κ ≤ 𝔠) (hp : 𝔠 < 2 ^ κ) {I : Type} (hI : #I = 2 ^ κ) :
    ∃ A : I → Set (Set ℕ), (∀ i, CardinalCharacteristics.IsAlmostDisjointFamily (A i)) ∧
      (∀ i, #(A i) = κ) ∧ Pairwise fun i j ↦
        let E := C(OnePoint (PsiSpace (A i)), ℝ)
        let F := C(OnePoint (PsiSpace (A j)), ℝ)
        BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) ∧
          ¬ Nonempty (E ≃L[ℝ] F) := by
  obtain ⟨A, ha, hm, hn⟩ := exists_pairwise_nonisomorphic hκ hc hp hI
  refine ⟨A, ha, hm, fun i j hij ↦ ?_⟩
  obtain ⟨he, hd⟩ := compare_onePoint (ha i) (ha j) ((hm i).trans (hm j).symm)
  exact ⟨he, hd, hn hij⟩

/-- In ZFC this gives two to the continuum many examples. -/
theorem exists_pairwise_comparisons_continuum :
    ∃ A : Set ℝ → Set (Set ℕ), (∀ i, CardinalCharacteristics.IsAlmostDisjointFamily (A i)) ∧
      (∀ i, #(A i) = 𝔠) ∧ Pairwise fun i j ↦
        let E := C(OnePoint (PsiSpace (A i)), ℝ)
        let F := C(OnePoint (PsiSpace (A j)), ℝ)
        BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) ∧
          ¬ Nonempty (E ≃L[ℝ] F) :=
  exists_pairwise_comparisons aleph0_le_continuum le_rfl
    (Cardinal.cantor 𝔠) (by rw [mk_set, mk_real])

end TopologyByExample.PsiSpace
