/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import Mathlib.Topology.Covering.Basic
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Topology.Order.Rolle
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Maps onto solenoids

Let `X` be a compact connected space such that every map of `X` to the circle with continuous
`m`-th roots for arbitrarily large `m` has a continuous logarithm. Then there is no continuous map
of `X` onto the limit of a sequence of circles whose bonding maps are covering maps with at least
two points in each fibre. Indeed, such a map has coordinates `f n` with logarithms. The oscillation
of the logarithm of `f 0` is at least `2 ^ k` times that of the logarithm of `f k`, and the latter
is at least `2π`, because `f k` is onto.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SolenoidMaps

open CircleLogs

theorem exp_add_int (s : ℝ) (k : ℤ) : Circle.exp (s + k * (2 * Real.pi)) = Circle.exp s :=
  Circle.exp_eq_exp.2 ⟨k, rfl⟩

theorem exp_zpow (s : ℝ) (k : ℤ) : Circle.exp s ^ k = Circle.exp (k * s) := by
  rw [← Circle.exp_zsmul, zsmul_eq_mul]

/-- A lift of an open map of the circle has no local maximum or minimum. -/
theorem not_isLocalExtr {B : Circle → Circle} (hB : IsOpenMap B) {H : ℝ → ℝ} (hH : Continuous H)
    (h : ∀ t, Circle.exp (H t) = B (Circle.exp t)) (c : ℝ) : ¬ IsLocalExtr H c := by
  have hpi := Real.pi_gt_three
  have key : ∀ σ : ℝ, |σ| = 1 → ¬ ∀ᶠ t in 𝓝 c, σ * H t ≤ σ * H c := fun σ hσ hc ↦ by
    have hσ2 : σ * σ = 1 := by
      rw [← abs_mul_abs_self, hσ, one_mul]
    have h1 : ∀ᶠ t in 𝓝 c, σ * H c - 1 < σ * H t :=
      ((by fun_prop : Continuous fun t ↦ σ * H t).tendsto c).eventually_const_lt (by linarith)
    obtain ⟨U, hU, hUo, hcU⟩ := eventually_nhds_iff.1 (hc.and h1)
    have h2 : IsOpen (B '' (Circle.exp '' U)) :=
      hB _ (Circle.isCoveringMap_exp.isOpenMap _ hUo)
    have h3 : Circle.exp (H c) ∈ B '' (Circle.exp '' U) :=
      ⟨_, ⟨c, hcU, rfl⟩, (h c).symm⟩
    have h4 : ∀ᶠ δ in 𝓝 (0 : ℝ), Circle.exp (H c + σ * δ) ∈ B '' (Circle.exp '' U) := by
      have h5 : Continuous fun δ : ℝ ↦ Circle.exp (H c + σ * δ) := by fun_prop
      refine h5.continuousAt.preimage_mem_nhds ?_
      rw [mul_zero, add_zero]
      exact h2.mem_nhds h3
    obtain ⟨ε, hε, h5⟩ := Metric.eventually_nhds_iff.1 h4
    let δ := min (ε / 2) 1
    have hδ0 : 0 < δ := by positivity
    have hδ1 : δ ≤ 1 := min_le_right _ _
    obtain ⟨_, ⟨t, ht, rfl⟩, h6⟩ := h5 (y := δ) (by
      rw [Real.dist_eq, sub_zero, abs_of_pos hδ0]
      exact (min_le_left _ _).trans_lt (by linarith))
    rw [← h] at h6
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 h6
    obtain ⟨h7, h8⟩ := hU t ht
    have h9 : σ * H t - σ * H c = δ + σ * k * (2 * Real.pi) := by
      rw [hk]
      linear_combination δ * hσ2
    have h10 : |σ * k| = |(k : ℝ)| := by rw [abs_mul, hσ, one_mul]
    rcases eq_or_ne k 0 with rfl | hk0
    · simp only [Int.cast_zero, mul_zero, zero_mul] at h9
      linarith
    · have h11 : (1 : ℝ) ≤ |σ * k| := by
        rw [h10]
        exact_mod_cast Int.one_le_abs hk0
      rcases le_abs.1 h11 with h12 | h12
      · nlinarith
      · nlinarith
  rintro (hc | hc)
  · exact key (-1) (by simp) (hc.mono fun t ht ↦ by linarith)
  · exact key 1 (by simp) (hc.mono fun t ht ↦ by linarith)

/-- A lift of an open map of the circle is strictly monotone. -/
theorem strictMono_or {B : Circle → Circle} (hB : IsOpenMap B) {H : ℝ → ℝ} (hH : Continuous H)
    (h : ∀ t, Circle.exp (H t) = B (Circle.exp t)) : StrictMono H ∨ StrictAnti H := by
  refine hH.strictMono_of_inj fun a b hab ↦ ?_
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · obtain ⟨c, -, hc⟩ := exists_isLocalExtr_Ioo hlt hH.continuousOn hab
    exact not_isLocalExtr hB hH h c hc
  · obtain ⟨c, -, hc⟩ := exists_isLocalExtr_Ioo hlt hH.continuousOn hab.symm
    exact not_isLocalExtr hB hH h c hc

/-- The canonical form of an open map of the circle. -/
structure HasForm (B : Circle → Circle) (E : ℤ) (P : Circle → ℝ) : Prop where
  isOpenMap : IsOpenMap B
  continuous : Continuous P
  eq : ∀ z, B z = z ^ E * Circle.exp (P z)

/-- The values of a lift grow by at least `2π |E|` on intervals of length at least `2π`. -/
theorem HasForm.le_abs_sub {B : Circle → Circle} {E : ℤ} {P : Circle → ℝ} (h : HasForm B E P)
    {s t : ℝ} (hst : s + 2 * Real.pi ≤ t) :
    2 * Real.pi * |(E : ℝ)| ≤
      |(E * t + P (Circle.exp t)) - (E * s + P (Circle.exp s))| := by
  have hpi := Real.pi_pos
  let H : ℝ → ℝ := fun t ↦ E * t + P (Circle.exp t)
  have hP := h.continuous
  have hH : Continuous H := by fun_prop
  have hB : ∀ t, Circle.exp (H t) = B (Circle.exp t) := fun t ↦ by
    rw [h.eq, exp_zpow, Circle.exp_add]
  have hper : H (s + 2 * Real.pi) = H s + 2 * Real.pi * E := by
    have h1 : Circle.exp (s + 2 * Real.pi) = Circle.exp s := by
      simp
    simp only [H, h1]
    ring
  change _ ≤ |H t - H s|
  rcases strictMono_or h.isOpenMap hH hB with hm | hm
  · have h2 := hm.monotone hst
    have h3 := hm.monotone (by linarith : s ≤ s + 2 * Real.pi)
    rw [hper] at h2 h3
    have h4 : 0 ≤ (E : ℝ) := by
      by_contra! h5
      nlinarith
    rw [abs_of_nonneg h4]
    exact (by linarith : _ ≤ H t - H s).trans (le_abs_self _)
  · have h2 := hm.antitone hst
    have h3 := hm.antitone (by linarith : s ≤ s + 2 * Real.pi)
    rw [hper] at h2 h3
    have h4 : (E : ℝ) ≤ 0 := by
      by_contra! h5
      nlinarith
    rw [abs_of_nonpos h4]
    exact (by linarith : _ ≤ -(H t - H s)).trans (neg_le_abs _)

/-- An open map of the circle with at least two points in a fibre has degree at least two. -/
theorem exists_hasForm {b : Circle → Circle} (hbc : Continuous b) (hbo : IsOpenMap b)
    {z w : Circle} (hzw : z ≠ w) (h : b z = b w) : ∃ E P, HasForm b E P ∧ 2 ≤ |E| := by
  have hpi := Real.pi_pos
  obtain ⟨E, P, hP, hE⟩ := exists_form hbc
  have hF : HasForm b E P := ⟨hbo, hP, hE⟩
  refine ⟨E, P, hF, ?_⟩
  let H : ℝ → ℝ := fun t ↦ E * t + P (Circle.exp t)
  have hH : Continuous H := by fun_prop
  have hB : ∀ t, Circle.exp (H t) = b (Circle.exp t) := fun t ↦ by
    rw [hE, exp_zpow, Circle.exp_add]
  have hm := strictMono_or hbo hH hB
  have key : ∀ s t : ℝ, s < t → t < s + 2 * Real.pi → b (Circle.exp s) = b (Circle.exp t) →
      2 ≤ |E| := fun s t hst hts hbe ↦ by
    have hper : H (s + 2 * Real.pi) = H s + 2 * Real.pi * E := by
      have h1 : Circle.exp (s + 2 * Real.pi) = Circle.exp s := by
        simp
      simp only [H, h1]
      ring
    rw [← hB, ← hB] at hbe
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 hbe
    rcases hm with hm | hm
    · have h1 := hm hst
      have h2 := hm hts
      rw [hper] at h2
      have h3 : (k : ℝ) < 0 := by
        by_contra! h5
        nlinarith
      have h4 : (0 : ℝ) < E + k := by
        by_contra! h5
        nlinarith
      have h3' : k < 0 := by exact_mod_cast h3
      have h4' : 0 < E + k := by exact_mod_cast h4
      rw [abs_of_nonneg (by omega)]
      omega
    · have h1 := hm hst
      have h2 := hm hts
      rw [hper] at h2
      have h3 : (0 : ℝ) < k := by
        by_contra! h5
        nlinarith
      have h4 : (E : ℝ) + k < 0 := by
        by_contra! h5
        nlinarith
      have h3' : 0 < k := by exact_mod_cast h3
      have h4' : E + k < 0 := by exact_mod_cast h4
      rw [abs_of_nonpos (by omega)]
      omega
  have hz := Complex.neg_pi_lt_arg (z : ℂ)
  have hz' := Complex.arg_le_pi (z : ℂ)
  have hw := Complex.neg_pi_lt_arg (w : ℂ)
  have hw' := Complex.arg_le_pi (w : ℂ)
  rcases lt_trichotomy (Complex.arg z) (Complex.arg w) with h1 | h1 | h1
  · exact key _ _ h1 (by linarith) (by rw [Circle.exp_arg, Circle.exp_arg, h])
  · exact absurd (by rw [← Circle.exp_arg z, h1, Circle.exp_arg]) hzw
  · exact key _ _ h1 (by linarith) (by rw [Circle.exp_arg, Circle.exp_arg, h])

variable {b : ℕ → Circle → Circle}

/-- The compositions of the bonding maps. -/
theorem exists_composition (hb : ∀ n, ∃ E P, HasForm (b n) E P ∧ 2 ≤ |E|) (k : ℕ) :
    ∃ B E P, HasForm B E P ∧ (2 : ℤ) ^ k ≤ |E| ∧
      ∀ s : ℕ → Circle, (∀ n, b n (s (n + 1)) = s n) → s 0 = B (s k) := by
  induction k with
  | zero => exact ⟨id, 1, fun _ ↦ 0, ⟨IsOpenMap.id, continuous_const, fun z ↦ by simp⟩, by simp,
      fun s _ ↦ rfl⟩
  | succ k ih =>
    obtain ⟨B, E, P, hB, hE, h⟩ := ih
    obtain ⟨E', P', hB', hE'⟩ := hb k
    have hbc : Continuous (b k) := by
      have := hB'.continuous
      rw [funext hB'.eq]
      fun_prop
    refine ⟨B ∘ b k, E' * E, fun z ↦ E * P' z + P (b k z),
      ⟨hB.isOpenMap.comp hB'.isOpenMap, ?_, fun z ↦ ?_⟩, ?_, fun s hs ↦ ?_⟩
    · exact (continuous_const.mul hB'.continuous).add (hB.continuous.comp hbc)
    · rw [comp_apply, hB.eq, Circle.exp_add, ← exp_zpow, ← mul_assoc, zpow_mul, ← mul_zpow,
        ← hB'.eq]
    · rw [abs_mul, pow_succ, mul_comm]
      exact mul_le_mul hE' hE (by positivity) (by positivity)
    · rw [h s hs, comp_apply, hs]

/-- Each point of a circle is a coordinate of a point of the limit. -/
theorem exists_thread {b : ℕ → Circle → Circle} (hb : ∀ n, Surjective (b n)) (k : ℕ) (z : Circle) :
    ∃ s : ℕ → Circle, (∀ n, b n (s (n + 1)) = s n) ∧ s k = z := by
  induction k generalizing b with
  | zero =>
    choose g hg using hb
    exact ⟨fun n ↦ Nat.rec z (fun n w ↦ g n w) n, fun n ↦ hg n _, rfl⟩
  | succ k ih =>
    obtain ⟨s, hs, hsk⟩ := ih (b := fun n ↦ b (n + 1)) fun n ↦ hb (n + 1)
    refine ⟨fun n ↦ Nat.casesOn n (b 0 (s 0)) s, fun n ↦ ?_, hsk⟩
    cases n with
    | zero => rfl
    | succ n => exact hs n

/-- A logarithm of a map of a connected compact space onto the circle has two values at distance
at least `2π`. -/
theorem exists_two_pi_le {X : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {t : X → ℝ} (ht : Continuous t) (h : Surjective fun x ↦ Circle.exp (t x)) :
    ∃ x y, t x + 2 * Real.pi ≤ t y := by
  have hpi := Real.pi_pos
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMinOn univ_nonempty ht.continuousOn
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isMaxOn univ_nonempty ht.continuousOn
  refine ⟨x, y, ?_⟩
  by_contra! hlt
  obtain ⟨u, hu⟩ := h (Circle.exp ((t x + t y) / 2 + Real.pi))
  obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 hu
  have h1 : t x ≤ t u := hx (mem_univ u)
  have h2 : t u ≤ t y := hy (mem_univ u)
  have h3 : (k : ℝ) < 0 := by
    by_contra! h5
    nlinarith
  have h4 : (-1 : ℝ) < k := by
    by_contra! h5
    nlinarith
  have h3' : k < 0 := by exact_mod_cast h3
  have h4' : -1 < k := by exact_mod_cast h4
  omega

/-- If maps to the circle with roots of arbitrarily large order have logarithms, then the space
cannot be mapped onto a solenoid. -/
theorem not_surjective {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X]
    (hX : ∀ f : X → Circle, Continuous f →
      (∀ M : ℕ, ∃ m ≥ M, ∃ r : X → Circle, Continuous r ∧ ∀ x, r x ^ m = f x) → Inessential f)
    (hb : ∀ n, ∃ E P, HasForm (b n) E P ∧ 2 ≤ |E|) (hbs : ∀ n, Surjective (b n))
    {f : X → {s : ℕ → Circle // ∀ n, b n (s (n + 1)) = s n}} (hf : Continuous f) :
    ¬ Surjective f := by
  intro hfs
  have hfc : ∀ n, Continuous fun x ↦ (f x).val n := fun n ↦
    (continuous_apply n).comp (continuous_subtypeVal.comp hf)
  have hlog : ∀ n, Inessential fun x ↦ (f x).val n := fun n ↦ by
    refine hX _ (hfc n) fun M ↦ ?_
    obtain ⟨B, E, P, hB, hE, h⟩ := exists_composition (b := fun i ↦ b (n + i))
      (fun i ↦ hb (n + i)) M
    have hP := hB.continuous
    have hM : M < E.natAbs := by
      have h1 : ((2 ^ M : ℕ) : ℤ) ≤ (E.natAbs : ℤ) := by
        rw [Int.natCast_natAbs]
        exact_mod_cast hE
      exact Nat.lt_two_pow_self.trans_le (by exact_mod_cast h1)
    have hE0 : (E.natAbs : ℝ) ≠ 0 := by
      have : E.natAbs ≠ 0 := by omega
      exact_mod_cast this
    have hc := hfc (n + M)
    refine ⟨E.natAbs, hM.le, fun x ↦ (f x).val (n + M) ^ E.sign *
      Circle.exp (P ((f x).val (n + M)) / E.natAbs), by fun_prop, fun x ↦ ?_⟩
    have h2 := h (fun i ↦ (f x).val (n + i)) fun i ↦ (f x).property (n + i)
    beta_reduce at h2
    rw [add_zero] at h2
    rw [h2, hB.eq, mul_pow, ← Circle.exp_nsmul, nsmul_eq_mul, mul_div_cancel₀ _ hE0,
      ← zpow_natCast, ← zpow_mul, Int.sign_mul_natAbs]
  obtain ⟨t, ht, hte⟩ := hlog 0
  obtain ⟨R, hR⟩ := isCompact_univ.exists_bound_of_continuousOn ht.continuousOn
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt R (one_lt_two (α := ℝ))
  obtain ⟨B, E, P, hB, hE, h⟩ := exists_composition hb k
  have hP := hB.continuous
  obtain ⟨T, hT, hTe⟩ := hlog k
  beta_reduce at hte hTe
  obtain ⟨x, y, hxy⟩ := exists_two_pi_le hT fun z ↦ by
    obtain ⟨s, hs, hsk⟩ := exists_thread hbs k z
    obtain ⟨x, hx⟩ := hfs ⟨s, hs⟩
    exact ⟨x, (hTe x).symm.trans (by rw [hx]; exact hsk)⟩
  have h1 := hB.le_abs_sub hxy
  have h2 := CircleMaps.sub_eq_sub (φ := fun x ↦ E * T x + P (Circle.exp (T x))) (ψ := t)
    isPreconnected_univ (by fun_prop) ht.continuousOn (fun x _ ↦ by
      rw [Circle.exp_add, ← exp_zpow, ← hB.eq, ← hTe, ← hte]
      exact (h _ (f x).property).symm) (mem_univ x) (mem_univ y)
  beta_reduce at h2
  have h3 : (E * T y + P (Circle.exp (T y))) - (E * T x + P (Circle.exp (T x))) = t y - t x := by
    linarith
  rw [h3] at h1
  have h4 : (2 : ℝ) ^ k ≤ |(E : ℝ)| := by exact_mod_cast hE
  have h5 := hR x (mem_univ x)
  have h6 := hR y (mem_univ y)
  rw [Real.norm_eq_abs, abs_le] at h5 h6
  have h7 : |t y - t x| ≤ 2 * R := abs_le.2 ⟨by linarith [h5.2, h6.1], by linarith [h5.1, h6.2]⟩
  have h8 := mul_le_mul_of_nonneg_right Real.pi_gt_three.le (abs_nonneg (E : ℝ))
  linarith [abs_nonneg (E : ℝ)]

end TopologyByExample.OpenProblems.Resolved.SolenoidMaps
