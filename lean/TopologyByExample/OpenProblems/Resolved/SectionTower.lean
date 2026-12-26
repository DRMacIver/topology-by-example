/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.MomentProjection
import Mathlib.Tactic
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# A homeomorphism from a tower of sections

Let `d 0 = 0 ≤ d 1 ≤ …` with `N ≤ d (l + 1)`, and for every `k ≤ l + 1` let `σ k` be a Lipschitz map
of `Fin N → ℝ` which depends only on `proj (d k) u`, with `proj (d k) (σ k u) = proj (d k) u`. We
define a homeomorphism of `Fin N → ℝ`, Lipschitz in both directions: the coordinates
`d k ≤ i < d (k + 1)` of the image of `u` are those of `proj (d (k + 1)) (u - σ k u)`. If each
`σ (k + 1)` fixes the values of `σ k`, and the coordinates `i ≥ d k` of the image vanish, then
`σ k u = u`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SectionTower

open MomentProjection

variable {N : ℕ}

/-- The data for the construction. -/
structure Tower (N : ℕ) where
  /-- The number of steps. -/
  l : ℕ
  /-- The dimensions. -/
  d : ℕ → ℕ
  /-- The sections. -/
  σ : ℕ → (Fin N → ℝ) → Fin N → ℝ
  mono : Monotone d
  zero : d 0 = 0
  le : N ≤ d (l + 1)
  lipschitz : ∀ k ≤ l, ∃ K, LipschitzWith K (σ k)
  σ_proj : ∀ k ≤ l, ∀ u, σ k (proj (d k) u) = σ k u
  proj_σ : ∀ k ≤ l, ∀ u, proj (d k) (σ k u) = proj (d k) u

variable (T : Tower N)

/-- The step to which a coordinate belongs. -/
private def Tower.lev (i : Fin N) : ℕ := Nat.findGreatest (fun k ↦ T.d k ≤ i.val) T.l

private theorem lev_le (i : Fin N) : T.lev i ≤ T.l := Nat.findGreatest_le _

private theorem d_lev_le (i : Fin N) : T.d (T.lev i) ≤ i.val :=
  Nat.findGreatest_spec (P := fun k ↦ T.d k ≤ i.val) (Nat.zero_le _)
    (T.zero.trans_le (Nat.zero_le i.val))

private theorem lt_d_lev (i : Fin N) : i.val < T.d (T.lev i + 1) := by
  rcases (lev_le T i).lt_or_eq with h | h
  · exact not_le.1 (Nat.findGreatest_is_greatest (P := fun k ↦ T.d k ≤ i.val)
      (Nat.lt_succ_self _) h)
  · rw [h]
    exact i.isLt.trans_le T.le

private theorem lt_d_of_lev_lt {i : Fin N} {k : ℕ} (h : T.lev i < k) : i.val < T.d k :=
  (lt_d_lev T i).trans_le (T.mono h)

private theorem le_lev {i : Fin N} {k : ℕ} (h : T.d k ≤ i.val) : k ≤ T.lev i :=
  not_lt.1 fun h' ↦ h.not_gt (lt_d_of_lev_lt T h')

/-- The homeomorphism. -/
noncomputable def Tower.toFun (u : Fin N → ℝ) : Fin N → ℝ := fun i ↦
  proj (T.d (T.lev i + 1)) (u - T.σ (T.lev i) u) i

/-- The part of a vector which belongs to one step. -/
private noncomputable def Tower.cut (k : ℕ) (w : Fin N → ℝ) : Fin N → ℝ := fun i ↦
  if T.lev i = k then w i else 0

/-- The projections of the preimage. -/
private noncomputable def Tower.solve : ℕ → (Fin N → ℝ) → Fin N → ℝ
  | 0, _ => 0
  | k + 1, w => proj (T.d (k + 1)) (T.σ k (Tower.solve k w)) +
      (T.cut k w - proj (T.d k) (T.cut k w))

/-- The inverse of the homeomorphism. -/
noncomputable def Tower.invFun (w : Fin N → ℝ) : Fin N → ℝ := T.solve (T.l + 1) w

private theorem proj_top (u : Fin N → ℝ) : proj (T.d (T.l + 1)) u = u :=
  proj_eq_self fun i hi ↦ (hi.not_gt (i.isLt.trans_le T.le)).elim

private theorem proj_bot (u : Fin N → ℝ) : proj (T.d 0) u = 0 := by
  ext i
  exact proj_apply_of_le u (T.zero.trans_le (Nat.zero_le _))

private theorem proj_step {k : ℕ} (hk : k ≤ T.l) (u : Fin N → ℝ) :
    proj (T.d k) (proj (T.d (k + 1)) (u - T.σ k u)) = 0 := by
  rw [proj_proj (T.mono k.le_succ), map_sub, T.proj_σ k hk, sub_self]

private theorem solve_toFun (u : Fin N → ℝ) :
    ∀ k ≤ T.l + 1, T.solve k (T.toFun u) = proj (T.d k) u := by
  intro k
  induction k with
  | zero => exact fun _ ↦ (proj_bot T u).symm
  | succ k ih =>
    intro hk
    have hk : k ≤ T.l := by omega
    set z := proj (T.d (k + 1)) (u - T.σ k u) with hz
    set c := T.cut k (T.toFun u) with hc
    have h1 : ∀ i, T.lev i = k → c i = z i := fun i hi ↦ by
      rw [hc, Tower.cut, ite_eq_left hi, Tower.toFun, hi]
    have h2 : proj (T.d k) (z - c) = z - c := proj_eq_self fun i hi ↦ by
      rw [Pi.sub_apply]
      rcases (le_lev T hi).eq_or_lt with h | h
      · rw [h1 i h.symm, sub_self]
      · rw [hc, Tower.cut, ite_eq_right h.ne', sub_zero]
        exact proj_apply_of_le _ ((T.mono h).trans (d_lev_le T i))
    rw [map_sub, proj_step T hk, zero_sub] at h2
    have h3 : c - proj (T.d k) c = z := by
      rw [sub_eq_add_neg, h2]
      abel
    rw [Tower.solve, ih (by omega), T.σ_proj k hk, h3, hz, ← map_add, add_sub_cancel]

theorem Tower.invFun_toFun (u : Fin N → ℝ) : T.invFun (T.toFun u) = u := by
  rw [Tower.invFun, solve_toFun T u _ le_rfl, proj_top]

private theorem proj_solve_self (w : Fin N → ℝ) (k : ℕ) :
    proj (T.d k) (T.solve k w) = T.solve k w := by
  refine proj_eq_self fun i hi ↦ ?_
  cases k with
  | zero => rfl
  | succ k =>
    have h := le_lev T hi
    rw [Tower.solve, Pi.add_apply, Pi.sub_apply, proj_apply_of_le _ hi,
      proj_apply_of_le _ ((T.mono k.le_succ).trans hi), Tower.cut, ite_eq_right (by omega)]
    simp

private theorem proj_solve_succ (w : Fin N → ℝ) {k : ℕ} (hk : k ≤ T.l) :
    proj (T.d k) (T.solve (k + 1) w) = T.solve k w := by
  rw [Tower.solve, map_add, map_sub, proj_proj (T.mono k.le_succ), proj_proj le_rfl, sub_self,
    add_zero, T.proj_σ k hk, proj_solve_self]

private theorem proj_solve (w : Fin N → ℝ) {k j : ℕ} (hkj : k ≤ j) (hj : j ≤ T.l + 1) :
    proj (T.d k) (T.solve j w) = T.solve k w := by
  induction j, hkj using Nat.le_induction with
  | base => exact proj_solve_self T w k
  | succ j hkj ih =>
    rw [← ih (by omega), ← proj_solve_succ T w (k := j) (by omega), proj_proj (T.mono hkj)]

theorem Tower.toFun_invFun (w : Fin N → ℝ) : T.toFun (T.invFun w) = w := by
  ext i
  have hi := lev_le T i
  rw [Tower.toFun, Tower.invFun, map_sub, proj_solve T w (by omega) le_rfl,
    ← T.σ_proj _ hi (T.solve (T.l + 1) w), proj_solve T w (by omega) le_rfl, Tower.solve,
    add_sub_cancel_left, Pi.sub_apply, proj_apply_of_le _ (d_lev_le T i), sub_zero, Tower.cut]
  exact ite_eq_left rfl

private theorem exists_lipschitz_proj (d : ℕ) : ∃ K, LipschitzWith K (proj (N := N) d) :=
  ⟨_, (LinearMap.toContinuousLinearMap (proj (N := N) d)).lipschitzWith⟩

theorem Tower.exists_lipschitz_toFun : ∃ K, LipschitzWith K T.toFun := by
  have h : ∀ i, ∃ K, LipschitzWith K fun u ↦ T.toFun u i := fun i ↦ by
    obtain ⟨K, hK⟩ := T.lipschitz _ (lev_le T i)
    obtain ⟨K', hK'⟩ := exists_lipschitz_proj (N := N) (T.d (T.lev i + 1))
    exact ⟨_, (LipschitzWith.eval i).comp (hK'.comp (LipschitzWith.id.sub hK))⟩
  choose K hK using h
  refine ⟨Finset.univ.sup K, LipschitzWith.of_dist_le_mul fun u v ↦
    (dist_pi_le_iff (by positivity)).2 fun i ↦ ((hK i).dist_le_mul u v).trans ?_⟩
  exact mul_le_mul_of_nonneg_right (Finset.le_sup (f := K) (Finset.mem_univ i)) dist_nonneg

private theorem lipschitz_cut (k : ℕ) : LipschitzWith 1 (T.cut k) :=
  LipschitzWith.of_dist_le_mul fun u v ↦ by
    rw [NNReal.coe_one, one_mul]
    refine (dist_pi_le_iff dist_nonneg).2 fun i ↦ ?_
    by_cases h : T.lev i = k
    · rw [Tower.cut, Tower.cut, ite_eq_left h, ite_eq_left h]
      exact dist_le_pi_dist u v i
    · rw [Tower.cut, Tower.cut, ite_eq_right h, ite_eq_right h, dist_self]
      exact dist_nonneg

theorem Tower.exists_lipschitz_invFun : ∃ K, LipschitzWith K T.invFun := by
  have h : ∀ k ≤ T.l + 1, ∃ K, LipschitzWith K (T.solve k) := fun k ↦ by
    induction k with
    | zero => exact fun _ ↦ ⟨0, LipschitzWith.const 0⟩
    | succ k ih =>
      intro hk
      obtain ⟨K, hK⟩ := ih (by omega)
      obtain ⟨K₁, hK₁⟩ := T.lipschitz k (by omega)
      obtain ⟨K₂, hK₂⟩ := exists_lipschitz_proj (N := N) (T.d (k + 1))
      obtain ⟨K₃, hK₃⟩ := exists_lipschitz_proj (N := N) (T.d k)
      exact ⟨_, (hK₂.comp (hK₁.comp hK)).add
        ((lipschitz_cut T k).sub (hK₃.comp (lipschitz_cut T k)))⟩
  exact h _ le_rfl

/-- If the sections from `k` on fix `u`, then the coordinates from `d k` on of the image vanish. -/
theorem Tower.toFun_eq_zero {u : Fin N → ℝ} {k : ℕ} (h : ∀ j, k ≤ j → j ≤ T.l → T.σ j u = u)
    {i : Fin N} (hi : T.d k ≤ i.val) : T.toFun u i = 0 := by
  rw [Tower.toFun, h _ (le_lev T hi) (lev_le T i), sub_self, map_zero, Pi.zero_apply]

/-- If the coordinates from `d k` on of the image vanish, then the section `σ k` fixes `u`. -/
theorem Tower.σ_eq_self (hσ : ∀ k < T.l, ∀ u, T.σ (k + 1) (T.σ k u) = T.σ k u) {u : Fin N → ℝ}
    {k : ℕ} (hk : k ≤ T.l) (h : ∀ i : Fin N, T.d k ≤ i.val → T.toFun u i = 0) :
    T.σ k u = u := by
  -- the projection of `u` agrees with that of the section one step below
  have key : ∀ k ≤ T.l, (∀ i : Fin N, T.d k ≤ i.val → T.toFun u i = 0) →
      proj (T.d (k + 1)) u = proj (T.d (k + 1)) (T.σ k u) := fun k hk h ↦ by
    rw [← sub_eq_zero, ← map_sub, ← proj_step T hk u]
    refine (proj_eq_self fun i hi ↦ ?_).symm
    rcases (le_lev T hi).eq_or_lt with h' | h'
    · have h1 := h i hi
      rw [Tower.toFun, ← h'] at h1
      exact h1
    · exact proj_apply_of_le _ ((T.mono h').trans (d_lev_le T i))
  obtain ⟨n, hn⟩ : ∃ n, n = T.l - k := ⟨_, rfl⟩
  induction n generalizing k with
  | zero =>
    obtain rfl : k = T.l := by omega
    have h1 := key T.l le_rfl h
    rw [proj_top, proj_top] at h1
    exact h1.symm
  | succ n ih =>
    have h1 := ih (k := k + 1) (by omega) (fun i hi ↦ h i ((T.mono k.le_succ).trans hi))
      (by omega)
    rw [← hσ k (by omega) u, ← T.σ_proj (k + 1) (by omega), ← key k hk h,
      T.σ_proj (k + 1) (by omega), h1]

end TopologyByExample.OpenProblems.Resolved.SectionTower

end
