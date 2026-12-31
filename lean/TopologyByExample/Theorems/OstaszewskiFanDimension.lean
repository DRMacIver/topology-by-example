/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Covering dimension and exceptional fibres

A quotient with singleton fibres off a closed subspace of covering
dimension zero preserves upper bounds on covering dimension. Apply this
to the quotient presentation of a compact fan.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open PolishSpaces _root_.OnePoint
open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- First make each exceptional fibre belong to a unique member of the pulled-back
cover. All subsequent shrinkings that still cover are then saturated. -/
theorem quotient_dimension {q : X → Y} (hq : IsQuotientMap q)
    {D : Set Y} (hD : IsClosed D) (hd : CoveringDimLe D 0)
    (hinj : ∀ x y, q x = q y → q x ∉ D → x = y)
    {n : ℕ} (h : CoveringDimLe X n) : CoveringDimLe Y n := by
  intro m U ho hu
  obtain ⟨V, hv, hs, hc, hm⟩ := hd m (fun i ↦ (Subtype.val : D → Y) ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hu, preimage_univ])
  choose O hO he using fun i ↦ isOpen_induced_iff.mp (hv i)
  let W (i) := U i ∩ (O i ∪ Dᶜ)
  have hw (i) : IsOpen (W i) := (ho i).inter ((hO i).union hD.isOpen_compl)
  have H (y : D) (i) : y.val ∈ W i ↔ y ∈ V i := by
    rw [← he i]
    exact ⟨fun hi ↦ hi.2.resolve_right (not_not.mpr y.property), fun hi ↦
      ⟨hs i (he i ▸ hi), Or.inl hi⟩⟩
  have hcov : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ D
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (⟨y, hy⟩ : D))
      exact mem_iUnion.mpr ⟨i, (H ⟨y, hy⟩ i).mpr hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ y)
    exact mem_iUnion.mpr ⟨i, hi, Or.inr hy⟩
  obtain ⟨G, hg, hsub, hgc, hgm⟩ := h m (fun i ↦ q ⁻¹' W i)
    (fun i ↦ (hw i).preimage hq.continuous)
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  have sat (i) : q ⁻¹' (q '' G i) = G i := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨z, hz, heq⟩
    by_cases hx : q x ∈ D
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hgc.symm ▸ mem_univ x)
      let y : D := ⟨q x, hx⟩
      have hi : q x ∈ W i := heq ▸ (show q z ∈ W i from hsub i hz)
      have eq : i = j := (ncard_le_one_iff (toFinite _)).mp (hm y)
        ((H y i).mp hi) ((H y j).mp (hsub j hj))
      exact eq.symm ▸ hj
    exact (hinj x z heq.symm hx).symm ▸ hz
  refine ⟨fun i ↦ q '' G i, fun i ↦ hq.isOpen_preimage.mp (by rw [sat]; exact hg i),
    ?_, ?_, ?_⟩
  · rintro i _ ⟨x, hx, rfl⟩
    exact (hsub i hx).1
  · rw [← image_iUnion, hgc, image_univ, range_eq_univ.mpr hq.surjective]
  · intro y
    obtain ⟨x, rfl⟩ := hq.surjective y
    have heq (i) : q x ∈ q '' G i ↔ x ∈ G i := Set.ext_iff.mp (sat i) x
    simpa only [heq] using hgm x

private theorem unique_fold {X : Type*} (x y : OnePoint X × I) (he : fold x = fold y)
    (hx : fold x ∉ ({∞} : Set (Fan X))) : x = y := by
  obtain ⟨x, t⟩ := x
  obtain ⟨y, u⟩ := y
  cases x with
  | infty => exact (hx (fold_apex _)).elim
  | coe x =>
    cases y with
    | infty => exact (hx (he.trans (fold_apex _))).elim
    | coe y =>
      rcases cases_time t with rfl | ⟨s, rfl⟩
      · exact (hx (fold_zero _)).elim
      rcases cases_time u with rfl | ⟨r, rfl⟩
      · exact (hx (he.trans (fold_zero _))).elim
      rw [fold_full, fold_full] at he
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
      rfl

/-- A compact fan on a locally compact zero-dimensional Hausdorff base
has covering dimension at most one. -/
theorem dimension [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X] :
    DimAtMostOneSpace (Fan X) :=
  ⟨quotient_dimension quotient_fold isClosed_singleton (coveringDimLe_of_subsingleton 0)
    unique_fold (prod_coveringDimLe_of_compact_zeroDimensional_compact
      unitInterval_dimAtMostOne.out)⟩

end TopologyByExample.OstaszewskiFan
