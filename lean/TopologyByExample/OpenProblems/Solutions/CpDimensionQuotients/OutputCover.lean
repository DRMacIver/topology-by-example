/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Solutions.TbeOp0056

/-!
# Testing covering dimension with finite coordinate families

An open cover of the compact output space can be tested by finitely many real-valued
functions. Any larger coordinate quotient with a dimension bound then supplies a
refinement of the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

/-- A finite open cover of a normal space can be refined by the positive sets
of finitely many real-valued continuous functions, one for each cover element. -/
theorem seed_coordinates {Y : Type} [TopologicalSpace Y] [NormalSpace Y]
    {k : ℕ} (U : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ f : Fin k → CpSpace Y, (∀ y, ∃ i, 0 < (f i).val y) ∧
      ∀ i y, 0 < (f i).val y → y ∈ U i := by
  obtain ⟨F, hcov, hcl, hsub⟩ := exists_iUnion_eq_closed_subset hU (fun _ ↦ Set.toFinite _) hc
  choose g hg₀ hg₁ _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hU i).isClosed_compl (hcl i) (disjoint_left.mpr fun _ h h' ↦ h (hsub i h'))
  refine ⟨fun i ↦ ⟨g i, (g i).continuous⟩, fun y ↦ ?_, fun i y hy ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    exact ⟨i, zero_lt_one.trans_eq (hg₁ i hi).symm⟩
  · by_contra hn
    exact (hg₀ i hn).not_gt hy

/-- If each finite set of output coordinates is contained in a projection
whose image has covering dimension at most n, then the output space does too. -/
theorem coveringDimLe_of_low_images {Y : Type} [TopologicalSpace Y] [NormalSpace Y] {n : ℕ}
    (low : ∀ S : Set (CpSpace Y), S.Finite →
      ∃ B : Set (CpSpace Y), S ⊆ B ∧ CoveringDimLe n (Image B)) : CoveringDimLe n Y := by
  intro k U hU hc
  obtain ⟨f, hpos, hsub⟩ := seed_coordinates U hU hc
  obtain ⟨B, hB, hd⟩ := low (range f) (finite_range f)
  let b (i : Fin k) : B := ⟨f i, hB (mem_range_self i)⟩
  let W (i : Fin k) : Set (Image B) := {y | 0 < y.val (b i)}
  have hW (i : Fin k) : IsOpen (W i) :=
    isOpen_lt continuous_const ((continuous_apply (b i)).comp continuous_subtypeVal)
  have hcov : (⋃ i, W i) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨z, rfl⟩ := onto_project B y
    obtain ⟨i, hi⟩ := hpos z
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨m, V, hopen, hall, horder⟩ := hd k W hW hcov
  refine ⟨m, fun j ↦ project B ⁻¹' V j, fun j ↦ ⟨(hopen j).1.preimage (project B).continuous,
    ?_⟩, ?_, fun y ↦ horder (project B y)⟩
  · obtain ⟨i, hi⟩ := (hopen j).2
    exact ⟨i, fun y hy ↦ hsub i y (hi hy)⟩
  · rw [← preimage_iUnion, hall, preimage_univ]

/-- The compact Hausdorff dimension question reduces to finding compatible
countable coordinate quotients with a dimension bound on the input quotient. -/
theorem compact_of_paired_models
    (factorize : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
      [CompactSpace X] [CompactSpace Y] [T35Space X] [T35Space Y] {n : ℕ},
      AreTEquivalent X Y → CoveringDimLe n X → ∀ S : Set (CpSpace Y), S.Finite →
      ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
        S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B)) :
    CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact := by
  intro X Y _ _ n tX tY cX _ cY _ he hx
  apply coveringDimLe_of_low_images
  intro S hS
  obtain ⟨A, B, hA, hB, hincl, hd, equiv⟩ := factorize he hx S hS
  let : Countable A := hA
  let : Countable B := hB
  refine ⟨B, hincl, ?_⟩
  exact (Solutions.TbeOp0056.proved (Image A) (Image B) inferInstance (modelMetric A)
    inferInstance (modelMetric B) equiv n).mp hd

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
