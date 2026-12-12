/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage

/-!
# Open covers at finite stages of a sequence of coordinate sets

Every open set about a point in a coordinate image contains a basic neighborhood that
uses finitely many coordinates. Compactness allows a finite cover at the limit to be
refined by a cover pulled back from a single earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X : Type} [TopologicalSpace X]

private def restriction {S T : Set (CpSpace X)} (hs : S ⊆ T) : C(Image T, Image S) := by
  let f (p : Image T) : S → ℝ := fun s ↦ p.val ⟨s.val, hs s.prop⟩
  have h (p : Image T) : f p ∈ Image S := by
    obtain ⟨x, hx⟩ := p.prop
    exact ⟨x, funext fun s ↦ congrFun hx ⟨s.val, hs s.prop⟩⟩
  exact ⟨fun p ↦ ⟨f p, h p⟩,
    (continuous_pi fun i : S ↦ (continuous_apply (⟨i.val, hs i.prop⟩ : T)).comp
      (continuous_subtypeVal (p := (· ∈ Image T)))).subtype_mk _⟩

private theorem local_stage (A : ℕ → Set (CpSpace X)) (mono : Monotone A)
    (U : Set (Image (⋃ j, A j))) (uo : IsOpen U) (y : Image (⋃ j, A j)) (hy : y ∈ U) :
    ∃ j, ∃ V : Set (Image (A j)), IsOpen V ∧
      restriction (subset_iUnion A j) y ∈ V ∧ restriction (subset_iUnion A j) ⁻¹' V ⊆ U := by
  classical
  let S := ⋃ j, A j
  have basis := isTopologicalBasis_subtype
    (isTopologicalBasis_pi fun _ : S ↦ isTopologicalBasis_opens (α := ℝ)) (· ∈ Image S)
  obtain ⟨W, ⟨B, ⟨t, F, ht, rfl⟩, rfl⟩, hyW, inc⟩ := basis.exists_subset_of_mem_open hy uo
  choose l hl using fun f : S ↦ mem_iUnion.mp f.prop
  let j := F.sup l
  have inA (i : F) : i.val.val ∈ A j := mono (Finset.le_sup i.prop) (hl i.val)
  let V : Set (Image (A j)) := ⋂ i : F, {z | z.val ⟨i.val.val, inA i⟩ ∈ t i.val}
  have vo : IsOpen V := isOpen_iInter_of_finite fun i ↦
    (show IsOpen (t i.val) from ht i.val i.prop).preimage
      ((continuous_apply _).comp continuous_subtypeVal)
  refine ⟨j, V, vo, mem_iInter.mpr (fun i ↦ hyW i.val i.prop), ?_⟩
  intro z hz
  exact inc (fun i hi ↦ mem_iInter.mp hz ⟨i, hi⟩)

variable [CompactSpace X]

/-- Each finite open cover of an increasing countable coordinate image admits a refinement
pulled back from one of its coordinate stages. -/
theorem finite_stage_cover (A : ℕ → Set (CpSpace X)) (mono : Monotone A)
    {k : ℕ} (U : Fin k → Set (Image (⋃ j, A j)))
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ) :
    ∃ j l, ∃ V : Fin l → Set (Image (A j)), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, ∃ b, (project (A j)) ⁻¹' V i ⊆ (project (⋃ j, A j)) ⁻¹' U b := by
  classical
  let S := ⋃ j, A j
  have stage (y : Image S) : ∃ j, ∃ V : Set (Image (A j)), ∃ i,
      IsOpen V ∧ restriction (subset_iUnion A j) y ∈ V ∧
      restriction (subset_iUnion A j) ⁻¹' V ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ y)
    obtain ⟨j, V, vo, hy, inc⟩ := local_stage A mono _ (uo i) y hi
    exact ⟨j, V, i, vo, hy, inc⟩
  choose j V i vo hy sub using stage
  let O (y : Image S) := restriction (subset_iUnion A (j y)) ⁻¹' V y
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover O
    (fun y ↦ (vo y).preimage (restriction _).continuous) (fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩)
  let N := F.sup j
  let inc (y : F) : A (j y.val) ⊆ A N := mono (Finset.le_sup y.prop)
  let W (b : Fin F.card) := (restriction (inc (F.equivFin.symm b))) ⁻¹' V (F.equivFin.symm b).val
  refine ⟨N, F.card, W, fun b ↦ (vo _).preimage (restriction _).continuous, ?_, ?_⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨x, rfl⟩ := onto_project (A N) z
    obtain ⟨y, hyF, hx⟩ := mem_iUnion₂.mp (hF (mem_univ (project S x)))
    refine mem_iUnion.mpr ⟨F.equivFin ⟨y, hyF⟩, ?_⟩
    dsimp only [W]
    rw [Equiv.symm_apply_apply]
    exact hx
  · intro b
    let y := (F.equivFin.symm b).val
    exact ⟨i y, fun x hx ↦ sub y (show project S x ∈ O y from hx)⟩

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
