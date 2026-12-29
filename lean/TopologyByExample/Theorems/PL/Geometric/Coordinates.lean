/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Convex.SimplicialComplex.Basic

/-!
# Finite barycentric coordinates for labelled geometric simplices

A convex combination on a face is regarded as a weight vector on the entire
finite set of labels by extending it by zero. Independence ensures uniqueness
on a face. The intersection axiom will then give uniqueness across faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PL.Geometric

variable {V E : Type*} [Fintype V] [AddCommGroup E] [Module ℝ E]
  {s t : Finset V} {w w' : V → ℝ} {e : V ↪ E} {x : E}

/-- A probability vector supported by the indicated set of labels. -/
structure WeightsOn (s : Finset V) (w : V → ℝ) : Prop where
  /-- All coefficients are nonnegative. -/
  nonneg : ∀ i, 0 ≤ w i
  /-- Total mass. -/
  sum : ∑ i, w i = 1
  /-- All other coefficients vanish. -/
  outside : ∀ i ∉ s, w i = 0

namespace WeightsOn

theorem mono (h : WeightsOn s w) (hst : s ⊆ t) : WeightsOn t w :=
  ⟨h.nonneg, h.sum, fun i hi ↦ h.outside i (fun h ↦ hi (hst h))⟩

theorem sum_face (h : WeightsOn s w) : ∑ i ∈ s, w i = 1 :=
  (Finset.sum_subset (Finset.subset_univ s) fun i _ hi ↦ h.outside i hi).trans h.sum

theorem sum_smul (h : WeightsOn s w) (v : V → E) :
    ∑ i ∈ s, w i • v i = ∑ i, w i • v i :=
  Finset.sum_subset (Finset.subset_univ s) fun i _ hi ↦ by
    rw [h.outside i hi, zero_smul]

theorem mem_convexHull (h : WeightsOn s w) (e : V ↪ E) :
    (∑ i, w i • e i) ∈ convexHull ℝ (s.map e : Set E) := by
  rw [← h.sum_smul e]
  refine (convex_convexHull ℝ _).sum_mem (fun i _ ↦ h.nonneg i) h.sum_face fun i hi ↦ ?_
  exact subset_convexHull ℝ _ (Finset.mem_map.mpr ⟨i, hi, rfl⟩)

theorem exists_of_mem_convexHull (hx : x ∈ convexHull ℝ (s.map e : Set E)) :
    ∃ w : V → ℝ, WeightsOn s w ∧ ∑ i, w i • e i = x := by
  classical
  obtain ⟨u, hu, hsum, hval⟩ := Finset.mem_convexHull'.mp hx
  rw [Finset.sum_map] at hsum hval
  let w := (s : Set V).indicator (fun i ↦ u (e i))
  have hw (i : V) (hi : i ∈ s) : w i = u (e i) := Set.indicator_of_mem hi _
  have hz (i : V) (hi : i ∉ s) : w i = 0 := Set.indicator_of_notMem hi _
  have h : WeightsOn s w := by
    refine ⟨fun i ↦ ?_, ?_, hz⟩
    · by_cases hi : i ∈ s
      · rw [hw i hi]
        exact hu _ (Finset.mem_map.mpr ⟨i, hi, rfl⟩)
      · exact (hz i hi).ge
    · rw [← Finset.sum_subset (Finset.subset_univ s) (fun i _ hi ↦ hz i hi)]
      exact (Finset.sum_congr rfl hw).trans hsum
  refine ⟨w, h, ?_⟩
  rw [← h.sum_smul e]
  exact (Finset.sum_congr rfl fun i hi ↦ congrArg (· • e i) (hw i hi)).trans hval

theorem unique (h : WeightsOn s w) (h' : WeightsOn s w')
    (hi : AffineIndependent ℝ (fun i : s ↦ e i))
    (he : ∑ i, w i • e i = ∑ i, w' i • e i) : w = w' := by
  have hs : ∑ i : s, w i = 1 := (Finset.sum_coe_sort s w).trans h.sum_face
  have hs' : ∑ i : s, w' i = 1 := (Finset.sum_coe_sort s w').trans h'.sum_face
  have hw : (fun i : s ↦ w i) = (fun i : s ↦ w' i) := by
    apply (affineIndependent_iff_eq_of_fintype_affineCombination_eq ℝ _).mp hi _ _ hs hs'
    rw [Finset.affineCombination_eq_linear_combination _ _ _ hs,
      Finset.affineCombination_eq_linear_combination _ _ _ hs',
      Finset.sum_coe_sort s (fun i ↦ w i • e i),
      Finset.sum_coe_sort s (fun i ↦ w' i • e i), h.sum_smul e, h'.sum_smul e]
    exact he
  funext i
  by_cases his : i ∈ s
  · exact congrFun hw ⟨i, his⟩
  · exact (h.outside i his).trans (h'.outside i his).symm

end WeightsOn

end TopologyByExample.PL.Geometric
