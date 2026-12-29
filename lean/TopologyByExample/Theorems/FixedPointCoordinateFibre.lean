/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFibrePlacement
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Placement by changing a single coordinate

The coordinate splitting is an isometry in the maximum norm.
Transporting vertical placement along this splitting therefore
preserves the displacement bound and support condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {P ι : Type} [TopologicalSpace P] [CompactSpace P] [Fintype ι]
local notation "V" => (ι → ℝ)

private theorem coordinate_split_dist [DecidableEq ι] (i : ι) (x y : V) :
    dist x y = dist (Homeomorph.funSplitAt ℝ i x) (Homeomorph.funSplitAt ℝ i y) := by
  let e := Homeomorph.funSplitAt ℝ i
  apply le_antisymm
  · rw [dist_pi_le_iff dist_nonneg, Prod.dist_eq]
    intro j
    by_cases h : j = i
    · subst j
      exact le_max_left _ _
    exact (dist_le_pi_dist (e x).2 (e y).2 ⟨j, h⟩).trans (le_max_right _ _)
  rw [Prod.dist_eq, max_le_iff]
  exact ⟨dist_le_pi_dist x y i, (dist_pi_le_iff dist_nonneg).mpr fun j ↦
    dist_le_pi_dist x y j.val⟩

/-- Place a compact family inside an open neighbourhood of all vertical
intervals between prescribed values on one coordinate. Only this coordinate
moves, and the displacement bound also controls the support. -/
theorem coordinate_fibre (i : ι) {u : P → V} {v : P → ℝ} (hu : Continuous u)
    (hv : Continuous v) {a : ℝ} (ha : 0 < a) (hd : ∀ x, dist (v x) (u x i) ≤ a)
    {U : Set V} (ho : IsOpen U)
    (hs : ∀ x y, (∀ j, j ≠ i → u x j = u y j) →
      ∀ w : V, (∀ j, j ≠ i → w j = u x j) → w i ∈ Icc (v x) (v y) → w ∈ U) :
    ∃ H : Isotopy V, (∀ t p j, j ≠ i → H.map t p j = p j) ∧
      (∀ t p, dist (H.map t p) p ≤ a) ∧
      (∀ t p, (∀ x, a ≤ dist p (u x)) → H.map t p = p) ∧
      ∀ x, H.map 1 (u x) ∈ U := by
  classical
  let e := Homeomorph.funSplitAt ℝ i
  let z x := (e (u x)).2
  have hz : Continuous z := (e.continuous.comp hu).snd
  have hsub : ∀ x y, z x = z y → ∀ w ∈ Icc (v x) (v y), (w, z x) ∈ e.symm ⁻¹' U := by
    intro x y hxy w hw
    have he := e.apply_symm_apply (w, z x)
    apply hs x y (fun j hj ↦ congrFun hxy ⟨j, hj⟩)
    · exact fun j hj ↦ congrFun (congrArg Prod.snd he) ⟨j, hj⟩
    · rw [show e.symm (w, z x) i = w from congrArg Prod.fst he]
      exact hw
  obtain ⟨G, hg, hd', hf, he⟩ := fibre_placement hz (continuous_pi_iff.mp hu i) hv ha hd
    (ho.preimage e.symm.continuous) hsub
  let H := G.conjugate e.symm
  have heq (t y) : e (H.map t y) = G.map t (e y) := e.apply_symm_apply _
  refine ⟨H, fun t y j hj ↦ ?_, fun t y ↦ ?_, fun t y hy ↦ ?_, fun x ↦ he x⟩
  · have h : (e (H.map t y)).2 = (e y).2 := by rw [heq, hg]
    exact congrFun h ⟨j, hj⟩
  · rw [coordinate_split_dist i, heq]
    exact hd' t (e y)
  apply e.injective
  rw [heq]
  exact hf t (e y) fun x ↦ (hy x).trans_eq (coordinate_split_dist i y (u x))

end TopologyByExample.FixedPointIndex
