/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHom
public import TopologyByExample.Spaces.CWDihedralCells
import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Spaces.CWDihedralCells
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Complex projective spaces as simply connected compact homogeneous CW complexes

The last nonzero coordinate indexes an open cell. The characteristic
vectors for the exceptional hyperplane in a blow-up supply the cells
of complex projective space itself. The affine cover proves simple
connectivity by induction and gives local homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Projectivization

namespace TopologyByExample.BlowUp.CP

open CWComplexes CWManifolds

variable {n : ℕ}

open Classical in
private def cell (i : Fin (n + 1)) (v : Fin (2 * i.val) → ℝ) : CP n :=
  if h : hyper i v ≠ 0 then mk ℂ (hyper i v) h else origin n

private theorem cell_eq (i : Fin (n + 1)) {v : Fin (2 * i.val) → ℝ} (hv : ‖v‖ ≤ 1) :
    cell i v = mk ℂ (hyper i v) (hyper_ne i hv) := by
  rw [cell, dite_eq_left (hyper_ne i hv)]

private theorem cell_eq_iff (i j : Fin (n + 1)) {v : Fin (2 * i.val) → ℝ}
    {w : Fin (2 * j.val) → ℝ} (hv : ‖v‖ ≤ 1) (hw : ‖w‖ ≤ 1) :
    cell i v = cell j w ↔ ∃ c : ℂ, c • hyper j w = hyper i v := by
  rw [cell_eq i hv, cell_eq j hw, mk_eq_mk_iff']

/-- The complex projective n-space carries a finite CW structure,
with a single cell in each even dimension through 2n. -/
theorem cw (n : ℕ) : CWComplexSpace (CP n) := by
  refine ⟨inferInstance, ⟨CWDihedral.assemble (fun i : Fin (n + 1) ↦ 2 * i.val)
    cell ?_ ?_ ?_ ?_ ?_⟩⟩
  · intro i
    rw [continuousOn_iff_continuous_domRestrict]
    have hc := (continuous_hyper i).comp
      (continuous_subtypeVal (p := fun v ↦ v ∈ closedBall 0 1))
    exact (continuous_mk (K := ℂ) hc fun v ↦ hyper_ne i
      (mem_closedBall_zero_iff.mp v.property)).congr fun v ↦
        (cell_eq i (mem_closedBall_zero_iff.mp v.property)).symm
  · intro i v hv w hw he
    have hv' := mem_ball_zero_iff.mp hv
    have hw' := mem_ball_zero_iff.mp hw
    obtain ⟨c, hc⟩ := (cell_eq_iff i i hv'.le hw'.le).mp he
    exact hyper_injective i hv' hw' hc
  · intro i j v w hv hw he
    have hv' := mem_ball_zero_iff.mp hv
    have hw' := mem_ball_zero_iff.mp hw
    obtain ⟨c, hc⟩ := (cell_eq_iff i j hv'.le hw'.le).mp he
    exact hyper_index hv' hw' hc
  · intro x
    induction x using Projectivization.ind with
    | h z hz =>
      obtain ⟨i, v, hv, c, hc⟩ := exists_hyper hz
      refine ⟨i, v, mem_ball_zero_iff.mpr hv, Eq.symm ?_⟩
      rw [cell_eq i hv.le, mk_eq_mk_iff']
      exact ⟨c, hc⟩
  · intro i j v w hv hw he
    have hv' := mem_sphere_zero_iff_norm.mp hv
    have hw' := mem_ball_zero_iff.mp hw
    obtain ⟨c, hc⟩ := (cell_eq_iff i j hv'.le hw'.le).mp he
    exact Nat.mul_lt_mul_of_pos_left (hyper_low hv' hw' hc) (by decide)

/-- Projective space is homogeneous in every dimension. -/
theorem homogeneous (n : ℕ) : HomogeneousSpace (CP n) := by
  have := path_projective n
  apply LocalModels.homogeneous
  exact ⟨2 * n, fun x ↦ show LocalModels.At x (Fin (2 * n) → ℝ) from
    (chart_projective x).change (realCoordinates n).toHomeomorph⟩

/-- Simple connectivity follows from the affine cover, since its
intersection retracts to a positive-dimensional sphere. -/
theorem simplyConnected (n : ℕ) : SimplyConnectedSpace (CP n) := by
  induction n with
  | zero =>
    have := path_projective 0
    have : Subsingleton (CP 0) := by
      have h : (affineSet 0 : Set (CP 0)) = univ := eq_univ_of_forall fun p ↦ by
        change p.rep 0 ≠ 0
        exact fun hp ↦ p.rep_ne_zero (funext fun i ↦ by
          rw [Subsingleton.elim (α := Fin 1) i 0, hp]; rfl)
      have hs : Subsingleton (affineSet 0 : Set (CP 0)) :=
        (affineHomeo 0).symm.toEquiv.subsingleton
      rw [h] at hs
      exact (Homeomorph.Set.univ (CP 0)).symm.toEquiv.subsingleton
    have : ContractibleSpace (CP 0) := nonempty_subsingleton_contractible
    exact contractible_simplyConnected
  | succ m ih =>
    have : SimplyConnectedSpace ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
      (hyperplaneEquiv m).simplyConnectedSpace_iff.mpr ih
    have : SimplyConnectedSpace (affineSet 0 : Set (CP (m + 1))) :=
      contractible_simplyConnected
    have := euclSphere_pathConnected (2 * m)
    have := pathConnectedSpace_of_homotopyEquiv (interEquiv m)
    exact simplyConnected_of_open_simplyConnected_cover isClosed_singleton.isOpen_compl
      (isOpen_affineSet 0) (cover_projective m)

end TopologyByExample.BlowUp.CP
