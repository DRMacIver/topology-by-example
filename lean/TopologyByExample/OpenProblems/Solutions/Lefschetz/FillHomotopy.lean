/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Fill

/-!
# A chain contraction for the augmented rational singular complex

Subtract the chosen filling of the boundary before taking a filling of
the remaining cycle. In degree zero the boundary is the augmentation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

private theorem aug_bd_zero (c : Ch X 1) : aug X (bd X 0 c) = 0 := by
  have h : (aug X).comp (bd X 0) = 0 := by
    refine Finsupp.lhom_ext fun s r ↦ ?_
    simp [bd, concreteBoundary_single, Fin.sum_univ_two]
  exact LinearMap.congr_fun h c

private def liftResidual (b : Ch X 0) (L : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) :
    ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)
  | 0 => (L 0).comp (LinearMap.id - (aug X).smulRight b)
  | n + 1 => (L (n + 1)).comp (LinearMap.id - (liftResidual b L n).comp (bd X n))

/-- A linear chain contraction in all degrees, including augmentation. -/
theorem global_contraction [RationallyAcyclicSpace X] :
    ∃ (b : Ch X 0) (H : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)),
      (∑ i ∈ b.support, b i) = 1 ∧
      (∀ c, bd X 0 (H 0 c) + aug X c • b = c) ∧
      (∀ n c, bd X (n + 1) (H (n + 1) c) + H n (bd X n c) = c) := by
  classical
  have := RationallyAcyclicSpace.pathConnected (X := X)
  let b : Ch X 0 := Finsupp.single (constSimplex 0 (Classical.arbitrary X)) 1
  have hb : aug X b = 1 := aug_single _ _
  choose L hL using acyclic_fill (X := X)
  let H := liftResidual b L
  have hzero (c : Ch X 0) : bd X 0 (H 0 c) + aug X c • b = c := by
    have hc : Cycle (c - aug X c • b) := by
      change aug X (c - aug X c • b) = 0
      rw [map_sub, map_smul, hb, smul_eq_mul, mul_one, sub_self]
    change bd X 0 (L 0 (c - aug X c • b)) + aug X c • b = c
    rw [hL 0 _ hc, sub_add_cancel]
  refine ⟨b, H, by simp [b], hzero, ?_⟩
  intro n
  induction n with
  | zero =>
    intro c
    have hc : Cycle (c - H 0 (bd X 0 c)) := by
      change bd X 0 (c - H 0 (bd X 0 c)) = 0
      rw [map_sub, sub_eq_zero]
      simpa only [aug_bd_zero, zero_smul, add_zero] using (hzero (bd X 0 c)).symm
    change bd X 1 (L 1 (c - H 0 (bd X 0 c))) + H 0 (bd X 0 c) = c
    rw [hL 1 _ hc, sub_add_cancel]
  | succ n ih =>
    intro c
    have hdd : bd X n (bd X (n + 1) c) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℚ X n) c
    have hc : Cycle (c - H (n + 1) (bd X (n + 1) c)) := by
      change bd X (n + 1) (c - H (n + 1) (bd X (n + 1) c)) = 0
      rw [map_sub, sub_eq_zero]
      simpa only [hdd, map_zero, add_zero] using (ih (bd X (n + 1) c)).symm
    change bd X (n + 2) (L (n + 2) (c - H (n + 1) (bd X (n + 1) c))) +
      H (n + 1) (bd X (n + 1) c) = c
    rw [hL _ _ hc, sub_add_cancel]

end TopologyByExample.Lefschetz
