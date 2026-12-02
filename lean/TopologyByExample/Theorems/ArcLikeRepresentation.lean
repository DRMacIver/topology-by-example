/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikeStages

/-!
# An actual inverse-sequence representation of arc-like compact metric spaces

The recursively extended finite stages determine actual bonding maps and
surjective coordinate approximations. Their quantitative bounds give a
homeomorphism to the interval inverse limit. The initial bonding maps are
not required to be onto; that normalization is a separate step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arbitrarily small-fiber interval maps construct a quantitatively controlled inverse system. -/
theorem HasIntervalMaps.exists_smallRadiusSystem (hX : HasIntervalMaps X) :
    ∃ D : ApproximateSystem X, (∀ i, D.radius i ≤ 1 / 8) ∧
      ∀ (i : ℕ) x y, 1 / ((i : ℝ) + 1) ≤ dist x y →
        2 * D.radius i < dist (D.coordinate i x) (D.coordinate i y) := by
  classical
  choose next bond hradius hearlier hstep using exists_next_stage hX
  let P : (n : ℕ) → Stage X n := Nat.rec (exists_initial_stage hX).some next
  let f : ℕ → C(I, I) := fun n ↦ bond n (P n)
  let g : ℕ → C(X, I) := fun n ↦ (P n).map
  let r : ℕ → ℝ := fun n ↦ (P n).radius n
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have earlier_eq (i n : ℕ) (hin : i ≤ n) : (P n).earlier i = transition f i n := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      exact (P 0).earlier_self
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rw [transition_eq_id f (n + 1) (n + 1) le_rfl]
        exact (P (n + 1)).earlier_self
      · have hn : i ≤ n := by omega
        rw [transition_succ f i n hn]
        exact (hearlier n (P n) i hn).trans (congrArg (fun k : C(I, I) ↦ k.comp (f n)) (ih hn))
  refine ⟨{ bonding := f
            coordinate := g
            radius := r
            radius_pos := fun i ↦ (P i).radius_pos i
            onto := fun i ↦ (P i).onto
            step_bound := ?_
            separates := ?_ }, (fun i ↦ (P i).radius_small i),
      fun i x y hxy ↦ (P i).separates x y hxy⟩
  · intro i n hin x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin, earlier_eq i n hin,
      show (next n (P n)).earlier i = (P (n + 1)).earlier i from rfl,
      earlier_eq i (n + 1) (by omega)] at h
    simpa only [coordinateApproximation_eq_transition f g i n hin,
      coordinateApproximation_eq_transition f g i (n + 1) (by omega),
      ContinuousMap.comp_apply, g] using h
  · intro x y hxy
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨i, (P i).separates x y hi.le⟩

/-- Arc-like compact metric spaces admit an actual interval inverse-limit homeomorphism. -/
theorem HasIntervalMaps.exists_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun _ ↦ I) f) := by
  obtain ⟨D, _, _⟩ := hX.exists_smallRadiusSystem
  exact ⟨D.bonding, ⟨D.homeomorph⟩⟩

/-- Arc-like maps construct exact compatible interval coordinates
with a prescribed shrinking scale. -/
theorem HasIntervalMaps.exists_exact_coordinates (hX : HasIntervalMaps X) :
    ∃ (f : ℕ → C(I, I)) (g : ℕ → C(X, I)),
      (∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1))) ∧
      ∀ n x, f n (g (n + 1) x) = g n x := by
  obtain ⟨D, _, hsep⟩ := hX.exists_smallRadiusSystem
  refine ⟨D.bonding, D.limitCoordinate, ?_, D.bonding_limitCoordinate⟩
  intro n x y he
  by_contra hd
  have hs := hsep n x y (not_lt.mp hd)
  have htri := dist_triangle (D.coordinate n x) (D.limitCoordinate n x) (D.coordinate n y)
  have hx := D.dist_coordinate_limit_le n x
  have hy := D.dist_coordinate_limit_le n y
  rw [he] at htri hx
  rw [dist_comm (D.limitCoordinate n y)] at htri
  linarith

end TopologyByExample.ArcLike
