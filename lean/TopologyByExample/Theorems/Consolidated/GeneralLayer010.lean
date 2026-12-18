/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer009

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer010`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1487/Witness.lean
section _Consolidated_001

/-!
# An infinite Hausdorff abelian group whose closed subgroups are all connected

`Witness` is the additive group of `ℝ` with the group norm `normN` of `TbeOp1487.Norm`.

## Main results

* `Witness` is a normed (hence Hausdorff, topological) abelian group, infinite, and connected:
  `normN y` is at most a constant times `|y|`, so the identity map from `ℝ` with its usual
  topology onto `Witness` is continuous (`continuous_toWitness`).
* `dense_zmultiples`: every nonzero cyclic subgroup of `Witness` is dense
  (`exists_normN_zsmul_sub_lt`).
* `connectedSpace_of_isClosed`: in a connected topological group in which every nontrivial
  cyclic subgroup is dense, every closed subgroup is trivial or the whole group, hence connected.
* `closedSubgroups_connected`: every closed subgroup of `Multiplicative Witness` is connected.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- `normN` as an additive group norm on `ℝ`. -/
def groupNorm : AddGroupNorm ℝ where
  toFun := normN
  map_zero' := normN_zero
  add_le' := normN_add_le
  neg' := normN_neg
  eq_zero_of_map_eq_zero' y hy := by
    by_contra h
    exact (normN_pos h).ne' hy

/-- The witness group: the additive group of `ℝ` with the norm `normN`. -/
def Witness : Type := ℝ

instance : AddCommGroup Witness := inferInstanceAs (AddCommGroup ℝ)

instance : NormedAddCommGroup Witness :=
  AddGroupNorm.toNormedAddCommGroup (E := Witness) groupNorm

instance : Infinite Witness := inferInstanceAs (Infinite ℝ)

/-- The identity map from `ℝ` to `Witness`, as an additive homomorphism. -/
def toWitness : ℝ →+ Witness := AddMonoidHom.id ℝ

/-- The norm of `Witness` is `normN`. -/
theorem norm_toWitness (y : ℝ) : ‖toWitness y‖ = normN y := rfl

/-- The identity from `ℝ` (usual topology) to `Witness` is continuous. -/
theorem continuous_toWitness : Continuous toWitness :=
  AddMonoidHomClass.continuous_of_bound toWitness
    (((2 : ℝ) ^ 0)⁻¹ * ∑ j, |atom 0 j| + 4) fun y ↦ by
      rw [norm_toWitness, Real.norm_eq_abs, mul_comm]
      exact normN_le y

/-- The identity from `ℝ` to `Witness` is surjective. -/
theorem surjective_toWitness : Function.Surjective toWitness := fun y ↦ ⟨y, rfl⟩

instance : ConnectedSpace Witness :=
  surjective_toWitness.connectedSpace continuous_toWitness

/-- Every nonzero cyclic subgroup of `Witness` is dense. -/
theorem dense_zmultiples {t : Witness} (ht : t ≠ 0) :
    Dense (AddSubgroup.zmultiples t : Set Witness) := by
  refine Metric.dense_iff.mpr fun x r hr ↦ ?_
  obtain ⟨k, hk⟩ := exists_normN_zsmul_sub_lt (t := (t : ℝ)) ht (x : ℝ) hr
  refine ⟨k • t, ?_, AddSubgroup.zsmul_mem_zmultiples t k⟩
  rw [Metric.mem_ball, dist_eq_norm]
  have e : (k • t - x : Witness) = (k * (show ℝ from t) - (show ℝ from x) : ℝ) := by
    change k • (show ℝ from t) - (show ℝ from x) = _
    rw [zsmul_eq_mul]
  rw [e]
  exact hk

/-- In a connected topological group in which every nontrivial cyclic subgroup is dense, every
closed subgroup is connected: it is trivial or the whole group. -/
theorem connectedSpace_of_isClosed {G : Type*} [Group G] [TopologicalSpace G] [ConnectedSpace G]
    (hd : ∀ g : G, g ≠ 1 → Dense (Subgroup.zpowers g : Set G)) (H : Subgroup G)
    (hH : IsClosed (H : Set G)) : ConnectedSpace H := by
  suffices hc : IsConnected (H : Set G) from isConnected_iff_connectedSpace.mp hc
  by_cases h : ∃ g ∈ H, g ≠ 1
  · obtain ⟨g, hgH, hg⟩ := h
    have hsub : (Subgroup.zpowers g : Set G) ⊆ H := Subgroup.zpowers_le.mpr hgH
    have huniv : (H : Set G) = univ :=
      eq_univ_of_univ_subset ((hd g hg).closure_eq ▸ closure_minimal hsub hH)
    rw [huniv]
    exact isConnected_univ
  · simp only [not_exists, not_and, not_not] at h
    have h1 : (H : Set G) = {1} := Set.eq_singleton_iff_unique_mem.mpr ⟨H.one_mem, h⟩
    rw [h1]
    exact isConnected_singleton

instance : Infinite (Multiplicative Witness) := inferInstanceAs (Infinite Witness)

instance : ConnectedSpace (Multiplicative Witness) := inferInstanceAs (ConnectedSpace Witness)

/-- Every nontrivial cyclic subgroup of `Multiplicative Witness` is dense. -/
theorem dense_zpowers {g : Multiplicative Witness} (hg : g ≠ 1) :
    Dense (Subgroup.zpowers g : Set (Multiplicative Witness)) := by
  have ht : Multiplicative.toAdd g ≠ 0 := hg
  have hsub : (AddSubgroup.zmultiples (Multiplicative.toAdd g) : Set Witness) ⊆
      (Subgroup.zpowers g : Set (Multiplicative Witness)) := by
    rintro x ⟨k, rfl⟩
    exact ⟨k, rfl⟩
  exact (dense_zmultiples ht).mono hsub

/-- Every closed subgroup of `Multiplicative Witness` is connected. -/
theorem closedSubgroups_connected (H : Subgroup (Multiplicative Witness))
    (hH : IsClosed (H : Set (Multiplicative Witness))) : ConnectedSpace H :=
  connectedSpace_of_isClosed (fun _ hg ↦ dense_zpowers hg) H hH

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end

end _Consolidated_001
