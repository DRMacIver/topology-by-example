/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRadial
public import TopologyByExample.Theorems.FixedPointApproximation
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Moving a punctured ball while retaining previous displacements

The boundary values of a small displacement field can be approximated by
a field with no zeros. Coning the latter leaves only a possible zero at
the origin. In a thin collar the two fields are close enough to interpolate
without introducing any zero on the compact set already being moved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [NormedAddCommGroup E] [ProperSpace E]

private theorem boundary_collar (D C : C(E, E)) {η : ℝ}
    (h : ∀ x, ‖x‖ = 1 → dist (C x) (D x) < η) :
    ∃ r : ℝ, 1/2 ≤ r ∧ r < 1 ∧ ∀ x, r < ‖x‖ → ‖x‖ ≤ 1 → dist (C x) (D x) < η := by
  let K := closedBall (0 : E) 1 ∩ {x | η ≤ dist (C x) (D x)}
  have hk : IsCompact K := (isCompact_closedBall _ _).inter_right
    (isClosed_le continuous_const (C.continuous.dist D.continuous))
  suffices ∃ r : ℝ, 1/2 ≤ r ∧ r < 1 ∧ ∀ x ∈ K, ‖x‖ ≤ r by
    obtain ⟨r, hr, hr', hK⟩ := this
    exact ⟨r, hr, hr', fun x hx hx' ↦ lt_of_not_ge fun hd ↦
      hx.not_ge (hK x ⟨mem_closedBall_zero_iff.mpr hx', hd⟩)⟩
  by_cases hn : K.Nonempty
  · obtain ⟨x, hx, hmax⟩ := hk.exists_isMaxOn hn continuous_norm.continuousOn
    have hlt := lt_of_le_of_ne (mem_closedBall_zero_iff.mp hx.1)
      (fun he ↦ (h x he).not_ge hx.2)
    exact ⟨max (1/2) ‖x‖, le_max_left _ _, max_lt (by norm_num) hlt, fun _ hy ↦
      (hmax hy).trans (le_max_right _ _)⟩
  exact ⟨1/2, le_rfl, by norm_num, fun x hx ↦ (hn ⟨x, hx⟩).elim⟩

omit [ProperSpace E] in
private theorem lower_bound {K : Set E} (hK : IsCompact K)
    (D : C(E, E)) (hD : ∀ x ∈ K, D x ≠ 0) :
    ∃ η : ℝ, 0 < η ∧ ∀ x ∈ K, η ≤ ‖D x‖ := by
  have ho := (hK.image D.continuous).isClosed.isOpen_compl
  have hz : (0 : E) ∈ (D '' K)ᶜ := by
    rintro ⟨x, hx, he⟩
    exact hD x hx he
  obtain ⟨η, hη, hh⟩ := isOpen_iff.mp ho _ hz
  refine ⟨η, hη, fun x hx ↦ le_of_not_gt fun h ↦ ?_⟩
  exact hh (mem_ball_zero_iff.mpr h) ⟨x, hx, rfl⟩

variable [NormedSpace ℝ E]

private theorem blend {K : Set E} {η ε : ℝ} (D C : C(E, E))
    (hm : ∀ x ∈ K, η ≤ ‖D x‖) (hη : 0 < η)
    (h : ∀ x, ‖x‖ = 1 → dist (C x) (D x) < η)
    (hc : ∀ x, x ≠ 0 → C x ≠ 0)
    (hs : ∀ x, ‖x‖ ≤ 1 → ‖D x‖ < ε ∧ ‖C x‖ < ε) :
    ∃ B : C(E, E), (∀ x, ‖x‖ = 1 → B x = D x) ∧
      (∀ x, ‖x‖ ≤ 1 → ‖B x‖ < ε) ∧
      ∀ x, ‖x‖ ≤ 1 → x ≠ 0 → x ∈ K ∨ ‖x‖ ≤ 1/2 → B x ≠ 0 := by
  obtain ⟨r, hr, hr', hrD⟩ := boundary_collar D C h
  have hp : 0 < 1 - r := sub_pos.mpr hr'
  let t : C(E, ℝ) := ⟨fun x ↦ max 0 ((‖x‖ - r) / (1 - r)), by fun_prop⟩
  let B : C(E, E) := ⟨fun x ↦ t x • D x + (1 - t x) • C x, by fun_prop⟩
  have ht (x : E) : 0 ≤ t x := le_max_left _ _
  have hu (x : E) (hx : ‖x‖ ≤ 1) : 0 ≤ 1 - t x := by
    apply sub_nonneg.mpr
    exact max_le zero_le_one ((div_le_one hp).mpr (by linarith))
  refine ⟨B, ?_, ?_, ?_⟩
  · intro x hx
    have htx : t x = 1 := by
      change max 0 ((‖x‖ - r) / (1 - r)) = 1
      rw [hx, div_self hp.ne', max_eq_right zero_le_one]
    change t x • D x + (1 - t x) • C x = _
    rw [htx, one_smul, sub_self, zero_smul, add_zero]
  · intro x hx
    obtain ⟨hd, he⟩ := hs x hx
    exact mem_ball_zero_iff.mp ((convex_ball (0 : E) ε)
      (mem_ball_zero_iff.mpr hd) (mem_ball_zero_iff.mpr he)
      (ht x) (hu x hx) (add_sub_cancel _ _))
  · intro x hx hx' hK he
    by_cases hrx : r < ‖x‖
    · have hxK := hK.resolve_right (fun h ↦ hrx.not_ge (h.trans hr))
      have hb : B x ∈ ball (D x) η := (convex_ball (D x) η) (mem_ball_self hη)
        (mem_ball.mpr (hrD x hrx hx)) (ht x) (hu x hx) (add_sub_cancel _ _)
      rw [he, mem_ball, dist_zero_left] at hb
      exact hb.not_ge (hm x hxK)
    have htx : t x = 0 := max_eq_left
      (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (le_of_not_gt hrx)) hp.le)
    change t x • D x + (1 - t x) • C x = 0 at he
    rw [htx, zero_smul, zero_add, sub_zero, one_smul] at he
    exact hc x hx' he

variable {m : ℕ} [NeZero m]

local notation "V" => Fin m → ℝ

/-- Small changes inside the ball retain the given motion on a compact set
and move every noncentral point of the inner half ball. -/
theorem move_half_ball {K : Set V} (hK : IsCompact K) (F : C(V, V))
    (hF : ∀ x ∈ K, F x ≠ x) {ε : ℝ} (hε : 0 < ε)
    (hs : ∀ x, ‖x‖ ≤ 1 → ‖F x - x‖ < ε / 2) :
    ∃ G : C(V, V), (∀ x, ‖x‖ = 1 → G x = F x) ∧
      (∀ x, ‖x‖ ≤ 1 → ‖G x - x‖ < ε) ∧
      ∀ x, ‖x‖ ≤ 1 → x ≠ 0 → x ∈ K ∨ ‖x‖ ≤ 1/2 → G x ≠ x := by
  let D : C(V, V) := ⟨fun x ↦ F x - x, F.continuous.sub continuous_id⟩
  obtain ⟨η, hη, hm⟩ := lower_bound hK D (fun x hx ↦ sub_ne_zero.mpr (hF x hx))
  obtain ⟨H, hH, hH'⟩ := exists_nonvanishing_approximation (D.restrict (sphere 0 1))
    (lt_min hη (half_pos hε))
  have h (x : V) (hx : ‖x‖ = 1) : dist (cone H x) (D x) < η := by
    let u : sphere (0 : V) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr hx⟩
    change dist (cone H u) (D x) < η
    rw [cone_unit]
    exact (lt_min_iff.mp (hH' u)).1
  have hc (x : V) (hx : x ≠ 0) : cone H x ≠ 0 :=
    smul_ne_zero (norm_ne_zero_iff.mpr hx) (hH (direction x))
  have hb (u : sphere (0 : V) 1) : ‖H u‖ < ε := by
    have hd : dist (H u) (D u) < ε / 2 := (lt_min_iff.mp (hH' u)).2
    have hl : ‖D u‖ < ε / 2 := hs _ (mem_sphere_zero_iff_norm.mp u.property).le
    rw [← dist_zero_right]
    rw [← dist_zero_right] at hl
    exact (dist_triangle _ (D u) _).trans_lt ((add_lt_add hd hl).trans_eq (add_halves ε))
  have hd (x : V) (hx : ‖x‖ ≤ 1) : ‖D x‖ < ε ∧ ‖cone H x‖ < ε := by
    refine ⟨(hs x hx).trans (half_lt_self hε), ?_⟩
    change ‖‖x‖ • H (direction x)‖ < ε
    rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _)]
    exact (mul_le_of_le_one_left (norm_nonneg _) hx).trans_lt (hb _)
  obtain ⟨B, hB, hB', hB₀⟩ := blend D (cone H) hm hη h hc hd
  refine ⟨⟨fun x ↦ B x + x, B.continuous.add continuous_id⟩, ?_, ?_, ?_⟩
  · intro x hx
    change B x + x = F x
    rw [hB x hx]
    exact sub_add_cancel (F x) x
  · intro x hx
    change ‖B x + x - x‖ < ε
    rw [add_sub_cancel_right]
    exact hB' _ hx
  · intro x hx hx' hm he
    exact hB₀ x hx hx' hm (add_right_cancel (he.trans (zero_add x).symm))

end TopologyByExample.FixedPointIndex
