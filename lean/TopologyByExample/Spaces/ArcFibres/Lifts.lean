/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Height

/-!
# Prescribing a coordinate and the limiting height

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- A level in the continuous partition. -/
def level (t : I) : Set Space := {x | height x = t}

theorem compact_level (t : I) : IsCompact (level t) :=
  (isClosed_eq height_continuous continuous_const).isCompact

theorem level_of_approx {A : Set Space} (hA : IsCompact A) {t : I}
    (h : ∀ᶠ n in atTop, ∃ x ∈ A, dist (coord n x) t ≤ 2 * radius n) :
    ∃ x ∈ A, height x = t := by
  suffices t ∈ closure (height '' A) by
    rwa [(hA.image height_continuous).isClosed.closure_eq] at this
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, ⟨x, hx, hxt⟩, hn⟩ := (h.and (radius_bound_zero.eventually
    (gt_mem_nhds (half_pos hε)))).exists
  refine ⟨height x, mem_image_of_mem _ hx, (dist_triangle _ (coord n x) _).trans_lt ?_⟩
  rw [dist_comm t]
  change 2 * radius n < ε / 2 at hn
  linarith [dist_height x n]

theorem lift_level (n : ℕ) (t a : I) (ha : dist a t ≤ radius n / 2) :
    ∃ x : Space, coord n x = a ∧ height x = t := by
  apply level_of_approx (A := {x | coord n x = a})
    (isClosed_eq (coord n).continuous continuous_const).isCompact
  filter_upwards [eventually_ge_atTop n] with m hm
  suffices ∃ x : Space, coord n x = a ∧ dist (coord m x) t ≤ radius m / 2 by
    obtain ⟨x, hx, h⟩ := this
    exact ⟨x, hx, by linarith [rad_pos m]⟩
  induction m, hm using Nat.le_induction with
  | base =>
    obtain ⟨x, hx⟩ := onto n a
    exact ⟨x, hx, hx.symm ▸ ha⟩
  | succ m hm ih =>
    obtain ⟨x, hx, h⟩ := ih
    obtain ⟨b, hb, he⟩ := (fold m).lift t _ h
    obtain ⟨y, hy⟩ := onto (m + 1) b
    refine ⟨y, ?_, by rwa [hy]⟩
    rw [← hx, ← prev_coord hm y, ← prev_coord hm x, ← bond_coord m y, hy, he]

theorem height_surjective : Function.Surjective height := by
  intro t
  obtain ⟨x, -, hx⟩ := lift_level 0 t t (by rw [dist_self]; exact (half_pos (rad_pos 0)).le)
  exact ⟨x, hx⟩

theorem level_nontrivial (t : I) : (level t).Nontrivial := by
  have hp := rad_pos 0
  obtain ⟨x, hx, hxt⟩ := lift_level 0 t t (by rw [dist_self]; exact (half_pos hp).le)
  obtain ⟨a, ha, hat⟩ : ∃ a : I, dist a t ≤ radius 0 / 2 ∧ a ≠ t := by
    by_cases ht : t.val ≤ 1 / 2
    · refine ⟨⟨t.val + radius 0 / 2, by constructor <;> linarith [t.property.1, rad_small 0]⟩,
        ?_, ne_of_gt (by change t.val < t.val + radius 0 / 2; linarith)⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_le]
      dsimp
      constructor <;> linarith
    · refine ⟨⟨t.val - radius 0 / 2, by constructor <;> linarith [t.property.2, rad_small 0]⟩,
        ?_, ne_of_lt (by change t.val - radius 0 / 2 < t.val; linarith)⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_le]
      dsimp
      constructor <;> linarith
  obtain ⟨y, hy, hyt⟩ := lift_level 0 t a ha
  exact ⟨y, hyt, x, hxt, fun h ↦ hat (hy.symm.trans ((congrArg (coord 0) h).trans hx))⟩

end TopologyByExample.ArcFibres
