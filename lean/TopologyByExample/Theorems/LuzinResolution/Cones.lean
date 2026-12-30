/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Space
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Positivity

/-!
# Tapered corrections at countably many fibres

Small disjoint cones near the sites give a continuous function of
positive time and the initial point. In a narrower cone the function
agrees with the prescribed coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- For a countable set of sites we can match the free coordinates
simultaneously inside cones of arbitrarily small positive height. -/
structure Correction (S : Set E) where
  /-- The bounded function matching the free coordinates near each site of `S`. -/
  val : ℝ × Space E → ℝ
  bound : ∀ a, |val a| ≤ 1
  cont : ∀ a, 0 < a.1 → ContinuousAt val a
  agrees : ∀ x ∈ S, ∃ ε > 0, ∀ (s : ℝ) (p : Space E),
    0 < s → s < ε → |t p - x| ≤ s → val (s, p) = z x p

private theorem shrink {S : Set E} {e : S → ℕ} (he : Injective e) (x : S) :
    ∃ r : ℝ, 0 < r ∧ r < 1 / ((e x : ℝ) + 1) ∧
    ∀ y, e y < e x → 4 * r < |(y.val : ℝ) - x.val| := by
  have hf := (finite_Iio (e x)).preimage he.injOn
  have hd : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ y ∈ e ⁻¹' Iio (e x),
      4 * r < |(y.val : ℝ) - x.val| := by
    refine (eventually_all_finite hf).mpr fun y hy ↦ ?_
    have hn : (y.val : ℝ) ≠ x.val := fun h ↦ (ne_of_lt hy)
      (congrArg e (Subtype.ext (Subtype.ext h)))
    have hp : 4 * (0 : ℝ) < |(y.val : ℝ) - x.val| := by
      rw [mul_zero]
      exact abs_pos.mpr (sub_ne_zero.mpr hn)
    exact ((continuous_const.mul continuous_id).continuousWithinAt
      (s := Ioi 0) (x := 0)).eventually (Iio_mem_nhds hp)
  have h₁ : ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < r := self_mem_nhdsWithin
  have h₂ : ∀ᶠ r : ℝ in 𝓝[>] 0, r < 1 / ((e x : ℝ) + 1) :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (by positivity))
  obtain ⟨r, hr, hr', hy⟩ := (h₁.and (h₂.and hd)).exists
  exact ⟨r, hr, hr', hy⟩

/-- A taper which vanishes unless the time is below the cutoff
and the distance is less than twice the time. -/
private noncomputable def taper (r d s : ℝ) : ℝ :=
  min 1 (max 0 (min (2 - 2 * s / r) (2 - d / s)))

private theorem taper_le (r d s : ℝ) : |taper r d s| ≤ 1 := by
  unfold taper
  rw [abs_of_nonneg (le_min zero_le_one (le_max_left _ _))]
  exact min_le_left _ _

private theorem taper_support {r d s : ℝ} (hr : 0 < r) (hs : 0 < s)
    (h : taper r d s ≠ 0) : s < r ∧ d < 2 * s := by
  have hp : 0 < min (2 - 2 * s / r) (2 - d / s) := by
    by_contra! hn
    exact h (by simp [taper, max_eq_left hn])
  obtain ⟨ha, hb⟩ := lt_min_iff.mp hp
  exact ⟨by linarith [(div_lt_iff₀ hr).mp (show 2 * s / r < 2 by linarith)],
    (div_lt_iff₀ hs).mp (by linarith)⟩

private theorem taper_core {r d s : ℝ} (hr : 0 < r) (hs : 0 < s)
    (ha : s < r / 2) (hb : d ≤ s) : taper r d s = 1 := by
  refine min_eq_left (le_max_of_le_right (le_min ?_ ?_))
  · linarith [(div_le_one hr).mpr (show 2 * s ≤ r by linarith)]
  linarith [(div_le_one hs).mpr hb]

/-- Existence of a correction. The injective numbering makes the
tapers locally finite at positive times. Later sites use a cutoff
small enough to miss every earlier cone. -/
theorem correction {S : Set E} (hc : S.Countable) : Nonempty (Correction S) := by
  classical
  have : Countable S := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  choose r hr hr' hsep using shrink he
  let w (x : S) (a : ℝ × Space E) := taper (r x) |t a.2 - x.val| a.1
  let f (x : S) (a : ℝ × Space E) := w x a * z x.val a.2
  let A (a : ℝ × Space E) := ∑ᶠ x, f x a
  have earlier {a : ℝ × Space E} (hs : 0 < a.1) {x y : S} (he' : e y < e x)
      (hx : w x a ≠ 0) (hy : w y a ≠ 0) : False := by
    obtain ⟨hsx, hdx⟩ := taper_support (hr x) hs hx
    have hdy := (taper_support (hr y) hs hy).2
    have h := abs_sub_le (y.val : ℝ) (t a.2) (x.val : ℝ)
    rw [abs_sub_comm _ (t a.2)] at h
    linarith [hsep x y he']
  have single {a : ℝ × Space E} (hs : 0 < a.1) {x : S} (hx : w x a ≠ 0) :
      A a = f x a := by
    refine finsum_eq_single _ x fun y hn ↦ ?_
    have hy : w y a = 0 := by
      by_contra hy
      rcases lt_or_gt_of_ne (he.ne hn) with h | h
      · exact earlier hs h hx hy
      exact earlier hs h hy hx
    exact mul_eq_zero_of_left hy _
  let b (a : ℝ × Space E) : ℝ := if 0 < a.1 then A a else 0
  refine ⟨b, ?_, ?_, ?_⟩
  · intro a
    unfold b
    split
    next hs =>
      by_cases hn : ∃ x, w x a ≠ 0
      · obtain ⟨x, hx⟩ := hn
        rw [single hs hx]
        unfold f
        rw [abs_mul]
        exact (mul_le_mul_of_nonneg_right (taper_le _ _ _) (abs_nonneg _)).trans
          (by rw [one_mul]; exact abs_z _ _)
      push Not at hn
      rw [show A a = 0 from finsum_eq_zero_of_forall_eq_zero fun x ↦
        mul_eq_zero_of_left (hn x) _]
      simp
    simp
  · intro a ha
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos ha))
    let F := (finite_Iio N).preimage he.injOn
    have hsum : ContinuousAt (fun b ↦ ∑ x ∈ F.toFinset, f x b) a := by
      refine tendsto_finsetSum _ fun x _ ↦ ?_
      change ContinuousAt (f x) a
      have h : a.1 ≠ 0 := ha.ne'
      have h' : r x ≠ 0 := (hr x).ne'
      unfold f w taper
      fun_prop
    refine hsum.congr ?_
    filter_upwards [continuous_fst.continuousAt.eventually
      (Ioi_mem_nhds (half_lt_self ha))] with q hq
    have hp := (half_pos ha).trans (show a.1 / 2 < q.1 from hq)
    rw [show b q = A q from ite_eq_left hp]
    symm
    refine finsum_eq_sum_of_support_subset _ ?_
    intro x hx
    rw [F.coe_toFinset]
    by_contra hn
    have hw : w x q ≠ 0 := left_ne_zero_of_mul (show f x q ≠ 0 from hx)
    have hlt := (taper_support (hr x) hp hw).1
    exact (not_lt_of_ge (le_of_lt hq)) (hlt.trans ((hr' x).trans (hN _ (le_of_not_gt hn))))
  · intro x hx
    let y : S := ⟨x, hx⟩
    refine ⟨r y / 2, half_pos (hr y), fun s p hs hsmall hd ↦ ?_⟩
    have hw : w y (s, p) = 1 := taper_core (hr y) hs hsmall hd
    rw [show b (s, p) = A (s, p) from ite_eq_left hs,
      single hs (hw.trans_ne one_ne_zero)]
    exact (congrArg (· * z x p) hw).trans (one_mul _)

end TopologyByExample.LuzinResolution
