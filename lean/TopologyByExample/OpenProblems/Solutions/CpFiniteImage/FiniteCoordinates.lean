/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# The finite-support part of the unit cube

This space is the union of its compact strata of bounded support size. It has no countable
network when there are uncountably many coordinates.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

variable (D : Type)

/-- The subspace of points with finite support. -/
abbrev Y := {v : D → unitInterval // {i | v i ≠ 0}.Finite}

/-- The functions on which at most `n` coordinates satisfy the predicate `P`. -/
def atMost {Z : Type*} (P : Z → D → Prop) (n : ℕ) : Set Z :=
  {f | ∀ s : Finset D, n < s.card → ∃ i ∈ s, ¬P f i}

/-- Bounding the number of coordinates that satisfy an open condition gives a closed set. -/
theorem isClosed_atMost {Z : Type*} [TopologicalSpace Z] (P : Z → D → Prop)
    (h : ∀ i, IsOpen {f | P f i}) (n : ℕ) : IsClosed (atMost D P n) := by
  classical
  have heq : atMost D P n =
      ⋂ s : Finset D, ⋂ _ : n < s.card, ⋃ i ∈ s, {f : Z | ¬P f i} := by
    ext f
    simp [atMost]
  rw [heq]
  exact isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
    s.finite_toSet.isClosed_biUnion fun i _ ↦ (h i).isClosed_compl

/-- A bound on the size of every finite subset of the support makes the support finite. -/
theorem finite_of_mem_atMost {Z : Type*} {P : Z → D → Prop} {z : Z} {n : ℕ}
    (hz : z ∈ atMost D P n) : {i | P z i}.Finite := by
  classical
  by_contra h
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq h (n + 1)
  obtain ⟨i, hi, hp⟩ := hz s (by omega)
  exact hp (hs hi)

/-- The size of a finite support bounds the size of its subsets. -/
theorem mem_atMost_of_finite {Z : Type*} {P : Z → D → Prop} {z : Z}
    (hz : {i | P z i}.Finite) : ∃ n, z ∈ atMost D P n := by
  classical
  refine ⟨hz.toFinset.card, fun s h ↦ ?_⟩
  by_contra! hn
  exact h.not_ge (Finset.card_le_card fun i hi ↦ hz.mem_toFinset.mpr (hn i hi))

/-- The finite-support cube is a countable union of compact strata. -/
theorem sigmaCompact : SigmaCompactSpace (Y D) := by
  classical
  let P (f : D → unitInterval) (i : D) := f i ≠ 0
  have heq : {v : D → unitInterval | {i | v i ≠ 0}.Finite} = ⋃ n, atMost D P n := by
    ext f
    constructor
    · exact fun h ↦ mem_iUnion.mpr (mem_atMost_of_finite D (P := P) (z := f) h)
    · exact fun h ↦ let ⟨_, hn⟩ := mem_iUnion.mp h; finite_of_mem_atMost D hn
  apply isSigmaCompact_univ_iff.mp
  have hr : range (fun v : Y D ↦ v.val) = {v : D → unitInterval | {i | v i ≠ 0}.Finite} :=
    ext fun f ↦ ⟨fun ⟨v, hv⟩ ↦ hv ▸ v.property, fun h ↦ ⟨⟨f, h⟩, rfl⟩⟩
  rw [Subtype.isSigmaCompact_iff, image_univ, hr, heq]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (isClosed_atMost D P
    (fun i ↦ isOpen_ne_fun (continuous_apply i) continuous_const) n).isCompact

/-- Each countable choice of network representatives misses an entire coordinate. -/
theorem no_network [Uncountable D] : ¬ HasCountableNetwork (Y D) := by
  classical
  rintro ⟨N, hN, net⟩
  let point (S : Set (Y D)) : Y D := if h : S.Nonempty then h.choose else ⟨0, by simp⟩
  have memPoint {S : Set (Y D)} (h : S.Nonempty) : point S ∈ S := by
    simpa [point, h] using h.choose_spec
  have hc := hN.biUnion (fun S _ ↦ (point S).property.countable)
  obtain ⟨d, hd⟩ := nonempty_compl.mpr (fun he ↦ not_countable_univ (α := D) (he ▸ hc))
  let spike : Y D := ⟨fun x ↦ if x = d then 1 else 0,
    (finite_singleton d).subset (by intro x hx; by_contra hn; simp [hn] at hx)⟩
  let U : Set (Y D) := {z | z.val d ≠ 0}
  have hU : IsOpen U :=
    isOpen_ne_fun ((continuous_apply d).comp continuous_subtypeVal) continuous_const
  obtain ⟨S, hS, hs, hsub⟩ := net U hU spike (by simp [U, spike])
  exact hd (mem_biUnion hS (hsub (memPoint ⟨_, hs⟩)))

/-- A threshold that sends small differences exactly to zero. -/
def clip (r : ℝ) : unitInterval := ⟨min 1 (max 0 (r - 1)), by
  constructor
  · positivity
  · exact min_le_left _ _⟩

/-- Thresholding and clipping is continuous. -/
theorem continuous_clip : Continuous clip :=
  Continuous.subtype_mk (continuous_const.min (continuous_const.max
    (continuous_id.sub continuous_const))) _

/-- Values at most one disappear under the threshold. -/
theorem clip_zero {r : ℝ} (hr : r ≤ 1) : clip r = 0 := by
  apply Subtype.ext
  simp [clip, max_eq_left (sub_nonpos.mpr hr)]

/-- A unit-interval value can be prescribed by adding one before thresholding. -/
theorem clip_shift (y : unitInterval) : clip ((y : ℝ) + 1) = y := by
  apply Subtype.ext
  simp [clip, max_eq_right y.property.1, min_eq_right y.property.2]

end TopologyByExample.OpenProblems.Solutions.FiniteCoordinates
