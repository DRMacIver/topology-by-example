/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Spaces.SorgenfreyLine
import Mathlib.Tactic.Linarith

/-!
# Asymmetric distance and convergent play on the Sorgenfrey line

Adding a unit penalty for leftward steps gives a compatible quasi-metric.
In the strong Choquet game the first player can keep moving strictly to
the right. No point in all the moves then has a local base among them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter

namespace TopologyByExample.SorgenfreyLine

private noncomputable def directedDist (x y : ℝₗ) : ℝ :=
  dist (toReal x) (toReal y) + if x ≤ y then 0 else 1

private theorem directedDist_basis (x : ℝₗ) :
    (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | directedDist x y < ε}) := by
  refine (nhds_basis_Ico x).to_hasBasis (fun y hxy ↦ ?_) fun ε he ↦ ?_
  · have hp := sub_pos.mpr (toReal_lt_toReal.mpr hxy)
    refine ⟨min 1 (toReal y - toReal x), lt_min zero_lt_one hp, fun z hz ↦ ?_⟩
    change directedDist x z < min 1 _ at hz
    unfold directedDist at hz
    split at hz
    · rename_i hxz
      rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr
        (toReal_le_toReal.mpr hxz)), add_zero] at hz
      exact ⟨hxz, toReal_lt_toReal.mp (by linarith [(lt_min_iff.mp hz).2])⟩
    · linarith [(lt_min_iff.mp hz).1, dist_nonneg (x := toReal x) (y := toReal z)]
  · refine ⟨toReal.symm (toReal x + ε), toReal_lt_toReal.mp (by
      rw [toReal.apply_symm_apply]; exact lt_add_of_pos_right _ he), fun y hy ↦ ?_⟩
    have h := toReal_lt_toReal.mpr hy.2
    rw [toReal.apply_symm_apply] at h
    change directedDist x y < ε
    rw [directedDist, ite_eq_left hy.1, add_zero, Real.dist_eq, abs_sub_comm,
      abs_of_nonneg (sub_nonneg.mpr (toReal_le_toReal.mpr hy.1))]
    exact sub_lt_iff_lt_add'.mpr h

/-- Penalize each leftward step by one unit in addition to the ordinary distance. -/
theorem quasiMetrizable : QuasiMetrizableSpace ℝₗ := by
  refine ⟨⟨directedDist, ?_, ?_, ?_, ?_, directedDist_basis⟩⟩
  · intro x y
    exact add_nonneg dist_nonneg (by split <;> norm_num)
  · intro x
    simp [directedDist]
  · intro x y h _
    unfold directedDist at h
    apply toReal.injective
    apply dist_eq_zero.mp
    split at h
    · simpa using h
    · linarith [dist_nonneg (x := toReal x) (y := toReal y)]
  · intro x y z
    unfold directedDist
    rw [add_add_add_comm (dist (toReal x) (toReal y))]
    apply add_le_add (dist_triangle _ _ _)
    split_ifs <;> norm_num
    order

private abbrev Move := {q : ℝₗ × Set ℝₗ // q.2 ∈ 𝓝 q.1 ∧ q.2 ⊆ Ici q.1}

/-- An increasing sequence of marks stays strictly below every point in the
intersection, so the moves cannot refine the right ray from such a point. -/
theorem not_convergentlyStronglyChoquet : ¬ ConvergentlyStronglyChoquetSpace ℝₗ := by
  rintro ⟨V, hv, hw⟩
  have step (n : ℕ) (t : Fin n → Move) (q : Move) :
      ∃ r : Move, q.val.1 < r.val.1 ∧ r.val.2 ⊆ V n (fun i ↦ (t i).val) q.val := by
    have hn := (hv n (fun i ↦ (t i).val) q.val q.property.1).1
    obtain ⟨b, hb, hsub⟩ := (nhds_basis_Ico q.val.1).mem_iff.mp hn
    obtain ⟨a, ha, hab⟩ := exists_between hb
    refine ⟨⟨(a, Ico a b), (nhds_basis_Ico a).mem_of_mem hab, fun _ hy ↦ hy.1⟩, ha, ?_⟩
    exact (Ico_subset_Ico_left ha.le).trans hsub
  choose next hn using step
  let F (n : ℕ) (t : ∀ i < n, Move) : Move :=
    match n with
    | 0 => ⟨(0, Ici 0), (isOpen_Ici _).mem_nhds le_rfl, Subset.rfl⟩
    | n + 1 => next n (fun i ↦ t i (i.isLt.trans n.lt_succ_self)) (t n n.lt_succ_self)
  let u := Nat.lt_wfRel.wf.fix F
  let p (n : ℕ) := (u n).val
  have hs (n : ℕ) : (p n).1 < (p (n + 1)).1 ∧
      (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n) := by
    have he : u (n + 1) = F (n + 1) (fun i _ ↦ u i) := WellFounded.fix_eq _ _ _
    unfold p
    rw [he]
    exact hn n (fun i ↦ u i) (u n)
  obtain ⟨x, hx, hb⟩ := hw p (fun n ↦ (u n).property.1) fun n ↦ (hs n).2
  obtain ⟨n, hsub⟩ := hb _ ((isOpen_Ici x).mem_nhds le_rfl)
  have hle : x ≤ (p n).1 := hsub (mem_of_mem_nhds (u n).property.1)
  exact (hs n).1.not_ge (le_trans ((u (n + 1)).property.2 (hx (n + 1))) hle)

end TopologyByExample.SorgenfreyLine
