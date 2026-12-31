/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsion
import all TopologyByExample.Theorems.CWTorsion

/-!
# Chosen lifts of base cells

Choose a lift of every characteristic disk of a CW complex to a regular
cover. Distinct translated open lifts are disjoint, and on the frontier
the projected cell dimension drops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric Topology

/-- Base cells indexed without specifying a dimension in advance. -/
abbrev BaseCell (X : Type) [TopologicalSpace X] [cw : CWComplex (univ : Set X)] :=
  Σ n, cw.cell n

variable {Γ U X : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] [cw : CWComplex (univ : Set X)] {p : U → X}
  (hp : IsQuotientCoveringMap p Γ)

include hp in
theorem exists_baseMap (b : BaseCell X) :
    ∃ f : (Fin b.1 → ℝ) → U, ContinuousOn f (closedBall 0 1) ∧
      ∀ v ∈ closedBall 0 1, p (f v) = cw.map b.1 b.2 v :=
  CWComplexes.LiftCells.lift_disk hp b.1 b.2

/-- One lift of each characteristic disk. -/
def baseMap (b : BaseCell X) : (Fin b.1 → ℝ) → U := (exists_baseMap hp b).choose

theorem base_cont (b : BaseCell X) : ContinuousOn (baseMap hp b) (closedBall 0 1) :=
  (exists_baseMap hp b).choose_spec.1

variable {b d : BaseCell X} {x : Fin b.1 → ℝ} {y : Fin d.1 → ℝ} {g : Γ}

theorem base_project (hx : x ∈ closedBall 0 1) : p (baseMap hp b x) = cw.map b.1 b.2 x :=
  (exists_baseMap hp b).choose_spec.2 x hx

theorem base_onto (u : U) : ∃ b x, x ∈ ball 0 1 ∧ ∃ g : Γ, g • u = baseMap hp b x := by
  obtain ⟨n, i, x, hx, he⟩ := mem_iUnion₂.mp
    (show p u ∈ ⋃ n, ⋃ i : RelCWComplex.cell (univ : Set X) n, RelCWComplex.openCell n i by
      rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
  refine ⟨⟨n, i⟩, x, hx, hp.apply_eq_iff_mem_orbit.mp ?_⟩
  rw [base_project hp (ball_subset_closedBall hx)]
  exact he

theorem base_unique (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1)
    (he : g • baseMap hp b x = baseMap hp d y) : b = d ∧ g = 1 := by
  have h := (hp.map_smul g).symm.trans (congrArg p he)
  rw [base_project hp (ball_subset_closedBall hx), base_project hp (ball_subset_closedBall hy)] at h
  have heq : b = d := CWComplex.eq_of_not_disjoint_openCell
    (C := (univ : Set X)) (j := b.2) (i := d.2)
    (not_disjoint_iff.mpr ⟨_, ⟨x, hx, h⟩, ⟨y, hy, rfl⟩⟩)
  subst d
  have hyx : x = y := (cw.map _ _).injOn (by rw [cw.source_eq]; exact hx)
    (by rw [cw.source_eq]; exact hy) h
  subst y
  have := hp.isCancelSMul
  exact ⟨rfl, IsCancelSMul.right_cancel g 1 _ (he.trans (one_smul _ _).symm)⟩

theorem base_inj {z : Fin b.1 → ℝ} (hx : x ∈ ball 0 1) (hz : z ∈ ball 0 1)
    (he : baseMap hp b x = baseMap hp b z) : x = z := by
  have h := congrArg p he
  rw [base_project hp (ball_subset_closedBall hx), base_project hp (ball_subset_closedBall hz)] at h
  exact (cw.map _ _).injOn (by rw [cw.source_eq]; exact hx)
    (by rw [cw.source_eq]; exact hz) h

theorem base_bound [T2Space X] (hx : x ∈ closedBall 0 1) (hy : y ∈ ball 0 1)
    (he : g • baseMap hp b x = baseMap hp d y) : d.1 ≤ b.1 ∧ (b.1 ≤ d.1 → x ∈ ball 0 1) := by
  rcases (mem_closedBall.mp hx).lt_or_eq with h | h
  · obtain ⟨rfl, _⟩ := base_unique hp h hy he
    exact ⟨le_rfl, fun _ ↦ h⟩
  have he' := (hp.map_smul g).symm.trans (congrArg p he)
  rw [base_project hp hx, base_project hp (ball_subset_closedBall hy)] at he'
  have hs := CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) b.1 b.2
    ⟨x, h, rfl⟩
  obtain ⟨m, hm, a, z, hz, ha⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  have heq : (⟨m, a⟩ : BaseCell X) = d := CWComplex.eq_of_not_disjoint_openCell
    (C := (univ : Set X)) (j := a) (i := d.2)
    (not_disjoint_iff.mpr ⟨_, ⟨z, hz, ha.trans he'⟩, ⟨y, hy, rfl⟩⟩)
  have hlt : d.1 < b.1 := by rw [← heq]; exact_mod_cast hm
  exact ⟨hlt.le, fun h ↦ (hlt.not_ge h).elim⟩

end TopologyByExample.TwistedTorus
