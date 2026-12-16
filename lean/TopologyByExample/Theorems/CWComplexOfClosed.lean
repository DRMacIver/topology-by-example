/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.CWComplex.Classical.Subcomplex
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A cell structure on a closed set makes it a CW-complex

A cell structure on a closed subset `C` of a Hausdorff space, together with a point of `C`, makes
the subspace `C` a CW-complex (`TopologyByExample.cwComplexSpaceOfClosed`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample

section Transport

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- A cell structure on a closed set `C` makes the subspace `C` a CW-complex. -/
theorem cwComplexSpaceOfClosed {C : Set X} (hC : IsClosed C) [cw : Topology.CWComplex C]
    (c₀ : X) (hc₀ : c₀ ∈ C) : CWComplexSpace C := by
  classical
  have hcl (n : ℕ) (i : cw.cell n) {v : Fin n → ℝ} (hv : v ∈ closedBall 0 1) :
      cw.map n i v ∈ C :=
    Topology.CWComplex.closedCell_subset_complex (C := C) n i ⟨v, hv, rfl⟩
  let F (n : ℕ) (i : cw.cell n) : PartialEquiv (Fin n → ℝ) C :=
    { toFun := fun v ↦ if h : cw.map n i v ∈ C then ⟨_, h⟩ else ⟨c₀, hc₀⟩
      invFun := fun y ↦ (cw.map n i).symm y
      source := ball 0 1
      target := Subtype.val ⁻¹' (cw.map n i).target
      map_source' := fun v hv ↦ by
        have hv' : v ∈ (cw.map n i).source := by rw [cw.source_eq]; exact hv
        simp only [mem_preimage, hcl n i (ball_subset_closedBall hv), dite_true]
        exact (cw.map n i).map_source hv'
      map_target' := fun y hy ↦ by
        rw [← cw.source_eq n i]
        exact (cw.map n i).map_target hy
      left_inv' := fun v hv ↦ by
        have hv' : v ∈ (cw.map n i).source := by rw [cw.source_eq]; exact hv
        simp only [hcl n i (ball_subset_closedBall hv), dite_true]
        exact (cw.map n i).left_inv hv'
      right_inv' := fun y hy ↦ by
        have he : cw.map n i ((cw.map n i).symm y) = y := (cw.map n i).right_inv hy
        have hmem : cw.map n i ((cw.map n i).symm y) ∈ C := by rw [he]; exact y.property
        change (if h : cw.map n i ((cw.map n i).symm y) ∈ C then (⟨_, h⟩ : C) else ⟨c₀, hc₀⟩) = y
        rw [dite_eq_left hmem]
        exact Subtype.ext he }
  have hF (n : ℕ) (i : cw.cell n) {v : Fin n → ℝ} (hv : v ∈ closedBall 0 1) :
      (F n i v : X) = cw.map n i v := by
    change ((if h : cw.map n i v ∈ C then (⟨cw.map n i v, h⟩ : C) else ⟨c₀, hc₀⟩ : C) : X) = _
    rw [dite_eq_left (hcl n i hv)]
  have hemb : IsClosedEmbedding (Subtype.val : C → X) := hC.isClosedEmbedding_subtypeVal
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun n ↦ cw.cell n) F (fun _ _ ↦ rfl) ?_ ?_ ?_ ?_
    ?_ ?_⟩⟩
  · intro n i
    refine hemb.isInducing.continuousOn_iff.2 ((cw.continuousOn n i).congr fun v hv ↦ ?_)
    exact hF n i hv
  · intro n i
    exact (cw.continuousOn_symm n i).comp continuous_subtypeVal.continuousOn fun _ hy ↦ hy
  · rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
    refine Set.disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne)
      ⟨v, hv, rfl⟩ ⟨u, hu, ?_⟩
    have := congrArg Subtype.val he
    rwa [hF m j (ball_subset_closedBall hu), hF n i (ball_subset_closedBall hv)] at this
  · intro n i
    obtain ⟨J, hJ⟩ := cw.mapsTo' n i
    refine ⟨J, fun v hv ↦ ?_⟩
    have hm := hJ hv
    simp only [mem_iUnion, exists_prop] at hm ⊢
    obtain ⟨m, hmn, j, hj, u, hu, he⟩ := hm
    refine ⟨m, hmn, j, hj, u, hu, Subtype.ext ?_⟩
    rw [hF m j hu, hF n i (sphere_subset_closedBall hv)]
    exact he
  · intro S _ hS
    refine hemb.isClosed_iff_image_isClosed.2 (cw.closed' _ (by
      rintro _ ⟨y, -, rfl⟩
      exact y.property) fun n j ↦ ?_)
    have he : Subtype.val '' S ∩ cw.map n j '' closedBall 0 1 =
        Subtype.val '' (S ∩ F n j '' closedBall 0 1) := by
      ext x
      constructor
      · rintro ⟨⟨y, hy, rfl⟩, v, hv, hvx⟩
        refine ⟨y, ⟨hy, v, hv, Subtype.ext ?_⟩, rfl⟩
        rw [hF n j hv]
        exact hvx
      · rintro ⟨y, ⟨hy, v, hv, rfl⟩, rfl⟩
        exact ⟨⟨_, hy, rfl⟩, v, hv, (hF n j hv).symm⟩
    rw [he]
    exact hemb.isClosedMap _ (hS n j)
  · apply eq_univ_of_forall
    intro y
    have hy : (y : X) ∈ ⋃ (n : ℕ) (j : cw.cell n), cw.map n j '' closedBall 0 1 := by
      rw [cw.union']
      exact y.property
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨n, j, v, hv, hvy⟩ := hy
    exact ⟨n, j, v, hv, Subtype.ext ((hF n j hv).trans hvy)⟩

end Transport

end TopologyByExample
