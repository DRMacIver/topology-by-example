/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Theorems.Banach.Sequence.Mazur
import TopologyByExample.Theorems.Banach.Sequence.Perturbation
import TopologyByExample.Theorems.Banach.Frechet.Coordinates

/-!
# A pre-Hilbert realization for σ-compact subspaces of a countable product of lines

First choose triangular coordinates in which every finite sequence is present and scale
them so that all members tend to zero. A real sequence `u` is encoded as an ℓ¹ sequence.
The normalized norm of its tail is `budget u n`. Start at `exp (u 0)` and spend a signed
amount `step r (u (n+1))` strictly between `-r` and `r`, then multiply what remains by four.
Eventually the normalized budget is exactly `1 + u n`, so the actual coordinates are
eventually a fixed geometric sequence plus linear terms. The norm graph criterion gives
continuity, and the inverse uses the norm and the coordinates to recover each budget.

The final change from ℓ¹ to ℓ² uses a coordinatewise perturbation of the Mazur map
which is linear in a suitable interval about zero. The eventual linear description
therefore produces an actual real vector subspace in the specified Hilbert space.

The selection of a basis of coordinate forms in `subspace` adapts code in
`Banach.Frechet.equiv_lines_of_closed_coordinates`, written by Codex under the direction
of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function TopologyByExample.Banach
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open scoped lp ENNReal

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2279

private abbrev H := TopologyByExample.WeakHilbert.H
private abbrev L := ℓ^1(ℕ, ℝ)

private def lo (x : ℝ) := max x (1 / 2) - 1 / 2 + 1 / (4 - 4 * min x (1 / 2))
private def unlo (x : ℝ) := max x (1 / 2) - 1 / 2 + (1 - 1 / (4 * min x (1 / 2)))
private def up (x : ℝ) := min x 1 + (1 - 1 / max x 1)
private def unup (x : ℝ) := min x 1 - 1 + 1 / (2 - max x 1)

private theorem lo_hi {x : ℝ} (h : 1 / 2 ≤ x) : lo x = x := by
  rw [lo, max_eq_left h, min_eq_right h]; ring

private theorem lo_pos (x : ℝ) : 0 < lo x := by
  rcases le_total (1 / 2) x with h|h
  · rw [lo_hi h]; linarith
  rw [lo, max_eq_right h, min_eq_left h, sub_self, zero_add]
  exact one_div_pos.mpr (by linarith)

private theorem unlo_lo (x : ℝ) : unlo (lo x) = x := by
  rcases le_total (1 / 2) x with h|h
  · rw [lo_hi h, unlo, max_eq_left h, min_eq_right h]; ring
  have h' : 0 < 4 - 4 * x := by linarith
  have hl : 1 / (4 - 4 * x) ≤ 1 / 2 := (div_le_iff₀ h').mpr (by linarith)
  rw [lo, max_eq_right h, min_eq_left h, sub_self, zero_add, unlo, max_eq_right hl,
    min_eq_left hl, sub_self, zero_add]
  field_simp
  ring

private theorem lo_unlo {x : ℝ} (hx : 0 < x) : lo (unlo x) = x := by
  rcases le_total (1 / 2) x with h|h
  · rw [unlo, max_eq_left h, min_eq_right h]
    convert lo_hi h using 2
    ring
  have hl : 1 - 1 / (4 * x) ≤ 1 / 2 := by
    have : 1 / 2 ≤ 1 / (4 * x) := (le_div_iff₀ (by positivity)).mpr (by linarith)
    linarith
  rw [unlo, max_eq_right h, min_eq_left h, sub_self, zero_add, lo, max_eq_right hl,
    min_eq_left hl, sub_self, zero_add, show 4 - 4 * (1 - 1 / (4 * x)) = 1 / x by
      field_simp; ring]
  field_simp

private theorem up_le {x : ℝ} (hx : x ≤ 1) : up x = x := by
  rw [up, min_eq_left hx, max_eq_right hx]; ring

private theorem up_bounds {x : ℝ} (h : 0 < x) : up x ∈ Ioo (0 : ℝ) 2 := by
  rcases le_total x 1 with h'|h'
  · rw [up_le h']; exact ⟨h, by linarith⟩
  rw [up, min_eq_right h', max_eq_left h']
  have : 1 / x ≤ 1 := (div_le_iff₀ h).mpr (by linarith)
  exact ⟨by linarith, by linarith [one_div_pos.mpr h]⟩

private theorem unup_up (x : ℝ) : unup (up x) = x := by
  rcases le_total x 1 with h|h
  · rw [up_le h, unup, min_eq_left h, max_eq_right h]; ring
  have hx : 0 < x := by linarith
  have hh : 1 ≤ 1 + (1 - 1 / x) := by
    have : 1 / x ≤ 1 := (div_le_iff₀ hx).mpr (by linarith)
    linarith
  rw [up, min_eq_right h, max_eq_left h, unup, min_eq_right hh, max_eq_left hh,
    sub_self, zero_add, show 2 - (1 + (1 - 1 / x)) = 1 / x by ring]
  field_simp

private theorem up_unup {x : ℝ} (h : x < 2) : up (unup x) = x := by
  rcases le_total x 1 with h'|h'
  · rw [unup, min_eq_left h', max_eq_right h', show x - 1 + 1 / (2 - 1) = x by ring, up_le h']
  have hx : 0 < 2 - x := by linarith
  have hh : 1 ≤ 1 / (2 - x) := (le_div_iff₀ hx).mpr (by linarith)
  rw [unup, min_eq_right h', max_eq_left h', sub_self, zero_add, up, min_eq_right hh,
    max_eq_left hh, one_div_one_div]
  ring

private def step (r y : ℝ) := r - r * up (min 1 (2*r) * lo (1+y) / (4*r))
private def readStep (r z : ℝ) := unlo (unup ((r-z)/r) * (4*r) / min 1 (2*r)) - 1

private theorem step_bounds {r : ℝ} (hr : 0 < r) (y : ℝ) : |step r y| < r := by
  have hl := lo_pos (1+y)
  have hu := up_bounds (show 0 < min 1 (2*r) * lo (1+y) / (4*r) by positivity)
  rw [step, abs_lt]
  constructor <;> nlinarith [hu.1, hu.2]

private theorem read_step {r : ℝ} (hr : 0 < r) (y : ℝ) : readStep r (step r y) = y := by
  have hm : 0 < min 1 (2*r) := by positivity
  rw [readStep, step, sub_sub_cancel, mul_div_cancel_left₀ _ hr.ne', unup_up,
    div_mul_cancel₀ _ (by positivity), mul_div_cancel_left₀ _ hm.ne', unlo_lo]
  ring

private theorem step_read {r z : ℝ} (hr : 0 < r) (hz : |z| < r) :
    step r (readStep r z) = z := by
  have hm : 0 < min 1 (2*r) := by positivity
  obtain ⟨h₁, h₂⟩ := abs_lt.mp hz
  have hs : 0 < (r-z)/r := div_pos (by linarith) hr
  have ht : (r-z)/r < 2 := (div_lt_iff₀ hr).mpr (by linarith)
  have hu : 0 < unup ((r-z)/r) := by
    rcases le_total ((r-z)/r) 1 with h|h
    · rw [unup, min_eq_left h, max_eq_right h]; linarith
    rw [unup, min_eq_right h, max_eq_left h, sub_self, zero_add]
    exact one_div_pos.mpr (by linarith)
  rw [step, readStep, add_sub_cancel, lo_unlo (by positivity), mul_div_cancel₀ _ hm.ne',
    mul_div_cancel_right₀ _ (by positivity), up_unup ht, mul_div_cancel₀ _ hr.ne', sub_sub_cancel]

private theorem step_small {r y : ℝ} (hr : 0 < r) (hy : |y| ≤ 1 / 4) :
    step r y = r - min 1 (2*r) * (1+y) / 4 ∧ 0 < step r y := by
  have h := abs_le.mp hy
  have hm : 0 < min 1 (2*r) := by positivity
  have hh : min 1 (2*r) * (1+y) / (4*r) < 1 := by
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [min_le_right (1 : ℝ) (2*r), h.2]
  have he : step r y = r - min 1 (2*r) * (1+y) / 4 := by
    rw [step, lo_hi (by linarith [h.1]), up_le hh.le]
    field_simp
  exact ⟨he, by rw [he]; linarith [(div_lt_iff₀ (by positivity)).mp hh]⟩

private abbrev P := ℕ → ℝ

private def budget (u : P) : ℕ → ℝ
  | 0 => Real.exp (u 0)
  | n + 1 => 4 * (budget u n - |step (budget u n) (u (n+1))|)

private theorem budget_pos (u : P) (n : ℕ) : 0 < budget u n := by
  induction n with
  | zero => exact Real.exp_pos _
  | succ n ih =>
    rw [budget]
    exact mul_pos (by norm_num) (sub_pos.mpr (step_bounds ih _))

private theorem budget_eventually (u : P) (hu : Tendsto u atTop (𝓝 0)) :
    ∀ᶠ n in atTop, budget u n = 1 + u n ∧ |u (n+1)| ≤ 1 / 4 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((hu.abs.congr' (Eventually.of_forall fun _ ↦ rfl)).eventually_le_const
      (show |(0 : ℝ)| < 1 / 4 by norm_num))
  have recu (n : ℕ) (h : N ≤ n) :
      budget u (n+1) = min 1 (2 * budget u n) * (1 + u (n+1)) := by
    obtain ⟨he, hp⟩ := step_small (budget_pos u n) (hN (n+1) (by omega))
    rw [budget, abs_of_pos hp, he]
    ring
  have reach : ∃ n ≥ N, 1 / 2 ≤ budget u n := by
    by_contra! h
    have hpow (k : ℕ) : (3/2 : ℝ)^k * budget u N ≤ budget u (N+k) := by
      induction k with
      | zero => simp
      | succ k ih =>
        rw [pow_succ, ← Nat.add_assoc, recu _ (by omega),
          min_eq_right (by linarith [h (N+k) (by omega)])]
        have hl := (abs_le.mp (hN (N+k+1) (by omega))).1
        nlinarith [budget_pos u (N+k)]
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt ((1 / 2) / budget u N)
      (show (1 : ℝ) < 3/2 by norm_num)
    linarith [(div_lt_iff₀ (budget_pos u N)).mp hk, h (N+k) (by omega), hpow k]
  obtain ⟨m, hm, h⟩ := reach
  have stay (n : ℕ) (hn : m ≤ n) : 1 / 2 ≤ budget u n := by
    induction n, hn using Nat.le_induction with
    | base => exact h
    | succ n hn ih =>
      rw [recu n (by omega), min_eq_left (by linarith)]
      linarith [(abs_le.mp (hN (n+1) (by omega))).1]
  filter_upwards [eventually_ge_atTop (m+1)] with n hn
  obtain _|n := n
  · omega
  exact ⟨by rw [recu n (by omega), min_eq_left (by linarith [stay n (by omega)]), one_mul],
    hN _ (by omega)⟩

private def w (n : ℕ) : ℝ := (1 / 4)^n
private def posn (u : P) (n : ℕ) := w n * step (budget u n) (u (n+1))
private def code (u : P) (n : ℕ) := 3/4 + u n - u (n+1) / 4

private theorem posn_code {u : P} (hu : Tendsto u atTop (𝓝 0)) :
    ∀ᶠ n in atTop, posn u n = w n * code u n := by
  filter_upwards [budget_eventually u hu, hu.abs.eventually_le_const
    (show |(0 : ℝ)| < 1 / 4 by norm_num)] with n hn hh
  rw [posn, (step_small (budget_pos u n) hn.2).1, hn.1,
    min_eq_left (by linarith [(abs_le.mp hh).1]), code]
  ring

private theorem hasSum_posn {u : P} (hu : Tendsto u atTop (𝓝 0)) :
    HasSum (fun n ↦ ‖posn u n‖) (budget u 0) := by
  have h (n : ℕ) : ∑ i ∈ Finset.range n, ‖posn u i‖ = budget u 0 - w n * budget u n := by
    induction n with
    | zero => simp [w]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih, posn, Real.norm_eq_abs, abs_mul, abs_of_pos
        (show 0 < w n by unfold w; positivity), budget.eq_2, show w (n+1) = w n / 4 by
          unfold w; rw [pow_succ]; ring]
      ring
  have hb : Tendsto (budget u) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1 : ℝ)) |>.add hu).congr'
      ((budget_eventually u hu).mono fun n hn ↦ hn.1.symm)
  have hw : Tendsto w atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  rw [hasSum_iff_tendsto_nat_of_nonneg (fun i ↦ norm_nonneg _) _, funext h]
  simpa using (tendsto_const_nhds (x := budget u 0)).sub (hw.mul hb)

private def enc (u : P) (hu : Tendsto u atTop (𝓝 0)) : L :=
  ⟨posn u, by
    apply memℓp_gen
    simpa only [ENNReal.toReal_one, Real.rpow_one] using (hasSum_posn hu).summable⟩

private theorem norm_enc (u : P) (hu : Tendsto u atTop (𝓝 0)) :
    ‖enc u hu‖ = budget u 0 := by
  apply HasSum.unique _ (hasSum_posn hu)
  simpa only [ENNReal.toReal_one, Real.rpow_one] using!
    lp.hasSum_norm (p := 1) (by simp) (enc u hu)


/- Reconstruct the budgets backwards across an arbitrary finite change of coordinates. -/
private theorem restore (x : P) {u : P} (hu : Tendsto u atTop (𝓝 0))
    (hx : ∀ᶠ n in atTop, x n = w n * code u n) :
    ∃ v : P, v =ᶠ[atTop] u ∧ posn v = x := by
  let z (n : ℕ) := x n / w n
  have hw (n : ℕ) : w n ≠ 0 := by unfold w; positivity
  have ha : ∀ᶠ n in atTop, z n = step (budget u n) (u (n+1)) := by
    filter_upwards [hx, posn_code hu] with n h h'
    rw [← h', posn] at h
    exact (div_eq_iff (hw n)).mpr (by rw [h, mul_comm])
  obtain ⟨N, hN⟩ := eventually_atTop.mp ha
  have aux (m : ℕ) (hm : m ≤ N) : ∃ b : P, b =ᶠ[atTop] budget u ∧
      ∀ i ≥ m, |z i| < b i ∧ b (i+1) = 4 * (b i - |z i|) := by
    induction hm using Nat.decreasingInduction with
    | self =>
      refine ⟨budget u, EventuallyEq.rfl, fun i hi ↦ ?_⟩
      rw [hN i hi]
      exact ⟨step_bounds (budget_pos _ _) _, rfl⟩
    | of_succ m hm ih =>
      obtain ⟨b, hb, hr⟩ := ih
      let a := b (m+1) / 4 + |z m|
      refine ⟨update b m a, ?_, fun i hi ↦ ?_⟩
      · filter_upwards [hb, eventually_gt_atTop m] with i he h
        rw [update_of_ne h.ne', he]
      rw [update_of_ne (by omega : i+1 ≠ m)]
      rcases hi.eq_or_lt with rfl|h
      · rw [update_self]
        have := (hr (m+1) le_rfl).1
        unfold a
        exact ⟨by linarith [abs_nonneg (z (m+1))], by ring⟩
      rw [update_of_ne h.ne']
      exact hr _ h
  obtain ⟨b, hb, hr⟩ := aux 0 (Nat.zero_le _)
  have hp (i : ℕ) : 0 < b i := (abs_nonneg _).trans_lt (hr i (Nat.zero_le _)).1
  let v (i : ℕ) := Nat.casesOn (motive := fun _ ↦ ℝ) i (Real.log (b 0))
    (fun n ↦ readStep (b n) (z n))
  have hv (n : ℕ) : step (b n) (v (n+1)) = z n :=
    step_read (hp n) (hr n (Nat.zero_le _)).1
  have hbud (n : ℕ) : budget v n = b n := by
    induction n with
    | zero => exact Real.exp_log (hp 0)
    | succ n ih => rw [budget, ih, hv, ← (hr n (Nat.zero_le _)).2]
  refine ⟨v, ?_, funext fun n ↦ ?_⟩
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hb.and ha)
    refine eventually_atTop.mpr ⟨k+1, fun i hi ↦ ?_⟩
    obtain _|i := i
    · omega
    obtain ⟨hi₁, hi₂⟩ := hk i (by omega)
    change readStep (b i) (z i) = _
    rw [hi₁, hi₂, read_step (budget_pos _ _)]
  rw [posn, hbud, hv]
  exact mul_div_cancel₀ _ (hw n)

private theorem enc_inj {u v : P} (hu : Tendsto u atTop (𝓝 0))
    (hv : Tendsto v atTop (𝓝 0)) (he : enc u hu = enc v hv) : u = v := by
  have h (n : ℕ) : step (budget u n) (u (n+1)) = step (budget v n) (v (n+1)) := by
    apply mul_left_cancel₀ (show w n ≠ 0 by unfold w; positivity)
    exact congrArg (fun x : L ↦ x n) he
  have hb (n : ℕ) : budget u n = budget v n := by
    induction n with
    | zero => rw [← norm_enc _ hu, ← norm_enc _ hv, he]
    | succ n ih => rw [budget, budget.eq_2, h n, ih]
  funext n
  cases n with
  | zero => exact Real.exp_injective (hb 0)
  | succ n => rw [← read_step (budget_pos u n) (u (n+1)), h, hb, read_step (budget_pos v n)]

variable {X : Type} [TopologicalSpace X]

private theorem step_cont {r y : X → ℝ} (hr : Continuous r) (hy : Continuous y)
    (hp : ∀ x, 0 < r x) : Continuous fun x ↦ step (r x) (y x) := by
  have hl : Continuous lo := by
    unfold lo
    exact ((continuous_id.max continuous_const).sub continuous_const).add
      (continuous_const.div (continuous_const.sub
        (continuous_const.mul (continuous_id.min continuous_const))) fun x ↦ by
          dsimp; linarith [min_le_right x (1/2 : ℝ)])
  have hu : Continuous up := by
    unfold up
    exact (continuous_id.min continuous_const).add (continuous_const.sub
      (continuous_const.div (continuous_id.max continuous_const) fun x ↦ by
        dsimp; linarith [le_max_right x (1 : ℝ)]))
  exact hr.sub (hr.mul (hu.comp (((continuous_const.min (continuous_const.mul hr)).mul
    (hl.comp (continuous_const.add hy))).div (continuous_const.mul hr)
      (fun x ↦ mul_ne_zero (by norm_num) (hp x).ne'))))

private theorem read_cont {r z : X → ℝ} (hr : Continuous r) (hz : Continuous z)
    (hp : ∀ x, 0 < r x) (hb : ∀ x, |z x| < r x) :
    Continuous fun x ↦ readStep (r x) (z x) := by
  let t (x : X) := (r x - z x) / r x
  have ht : Continuous t := (hr.sub hz).div hr fun x ↦ (hp x).ne'
  have h₂ (x : X) : t x < 2 := (div_lt_iff₀ (hp x)).mpr (by
    linarith [(abs_lt.mp (hb x)).1])
  have hu : Continuous fun x ↦ unup (t x) :=
    ((ht.min continuous_const).sub continuous_const).add (continuous_const.div
      (continuous_const.sub (ht.max continuous_const)) fun x ↦
        (sub_pos.mpr (max_lt (h₂ x) (by norm_num))).ne')
  have h₁ (x : X) : 0 < unup (t x) := by
    have h := (h₂ x)
    have : 0 < t x := div_pos (sub_pos.mpr (abs_lt.mp (hb x)).2) (hp x)
    rcases le_total (t x) 1 with h'|h'
    · rw [unup, min_eq_left h', max_eq_right h']; linarith
    rw [unup, min_eq_right h', max_eq_left h', sub_self, zero_add]
    exact one_div_pos.mpr (by linarith)
  let a x := unup (t x) * (4 * r x) / min 1 (2 * r x)
  have ha : Continuous a :=
    (hu.mul (continuous_const.mul hr)).div (continuous_const.min (continuous_const.mul hr))
      (fun x ↦ (show 0 < min 1 (2 * r x) by have := hp x; positivity).ne')
  have hap (x : X) : 0 < a x := by
    have := hp x
    have := h₁ x
    unfold a
    positivity
  exact (((ha.max continuous_const).sub continuous_const).add
    (continuous_const.sub (continuous_const.div
      (continuous_const.mul (ha.min continuous_const)) fun x ↦
        (show 0 < 4 * min (a x) (1/2) by have := hap x; positivity).ne'))).sub continuous_const

private theorem continuous_enc {u : X → P} (h : ∀ x, Tendsto (u x) atTop (𝓝 0)) :
    (Continuous fun x ↦ enc (u x) (h x)) ↔ Continuous u := by
  rw [continuous_lp_iff (by simp)]
  simp only [norm_enc]
  have hw (n : ℕ) : w n ≠ 0 := by unfold w; positivity
  constructor
  · rintro ⟨hc, hn⟩
    have hs (n : ℕ) : Continuous fun x ↦ step (budget (u x) n) (u x (n+1)) := by
      convert (hc n).div_const (w n) using 1
      funext x
      exact (mul_div_cancel_left₀ _ (hw n)).symm
    have hb (n : ℕ) : Continuous fun x ↦ budget (u x) n := by
      induction n with
      | zero => exact hn
      | succ n ih => exact continuous_const.mul (ih.sub (hs n).abs)
    refine continuous_pi fun n ↦ ?_
    cases n with
    | zero =>
      convert hn.log (fun x ↦ (budget_pos _ _).ne') using 1
      funext x
      exact (Real.log_exp _).symm
    | succ n =>
      simpa only [read_step (budget_pos _ _)] using read_cont (hb n) (hs n)
        (fun x ↦ budget_pos _ _) (fun x ↦ step_bounds (budget_pos _ _) _)
  intro hc
  have he (n : ℕ) := (continuous_apply n).comp hc
  have hb (n : ℕ) : Continuous fun x ↦ budget (u x) n := by
    induction n with
    | zero => exact (he 0).rexp
    | succ n ih =>
      exact continuous_const.mul (ih.sub (step_cont ih (he (n+1))
        (fun x ↦ budget_pos _ _)).abs)
  exact ⟨fun n ↦ continuous_const.mul (step_cont (hb n) (he (n+1))
    (fun x ↦ budget_pos _ _)), hb 0⟩

private def rise (b x : ℝ) := max b |x| * x

private theorem rise_strict {b : ℝ} (hb : 0 < b) : StrictMono (rise b) := by
  intro x y h
  have hx := hb.trans_le (le_max_left _ |x|)
  have hy := hb.trans_le (le_max_left _ |y|)
  unfold rise
  rcases le_total 0 x with h'|h'
  · have hm : max b |x| ≤ max b |y| :=
      max_le_max le_rfl (by rw [abs_of_nonneg h', abs_of_nonneg (h'.trans h.le)]; exact h.le)
    exact (mul_lt_mul_of_pos_left h hx).trans_le (mul_le_mul_of_nonneg_right hm (h'.trans h.le))
  rcases le_total 0 y with h''|h''
  · rcases h'.eq_or_lt with h₀|h₀
    · rw [h₀, mul_zero]; exact mul_pos hy (h₀ ▸ h)
    exact (mul_neg_of_pos_of_neg hx h₀).trans_le (mul_nonneg hy.le h'')
  have hm : max b |y| ≤ max b |x| :=
    max_le_max le_rfl (by rw [abs_of_nonpos h', abs_of_nonpos h'']; exact neg_le_neg h.le)
  exact (mul_le_mul_of_nonpos_right hm h').trans_lt (mul_lt_mul_of_pos_left h hy)

private def riseHomeo (b : ℝ) (hb : 0 < b) : ℝ ≃ₜ ℝ := by
  have hc : Continuous (rise b) := (continuous_const.max continuous_id.abs).mul continuous_id
  refine (StrictMono.orderIsoOfSurjective _ (rise_strict hb) ?_).toHomeomorph
  intro z
  let a := |z| + 1
  have ha : 0 < a := by unfold a; positivity
  have hh : z ∈ Icc (rise b (-a)) (rise b a) := by
    unfold rise
    rw [abs_neg, abs_of_pos ha, mul_neg]
    have hu : a ≤ max b a * a := by nlinarith [le_max_right b a,
      show 1 ≤ a from le_add_of_nonneg_left (abs_nonneg z)]
    unfold a at *
    exact ⟨by linarith [neg_le_abs z], by linarith [le_abs_self z]⟩
  obtain ⟨x, _, hx⟩ := intermediate_value_Icc (by linarith : -a ≤ a) hc.continuousOn hh
  exact ⟨x, hx⟩

private def b (n : ℕ) : ℝ := (1 / 2)^n
private theorem b_pos (n : ℕ) : 0 < b n := by unfold b; positivity
private theorem b_sq (n : ℕ) : b n ^ 2 = w n := by
  unfold b w
  rw [← pow_mul, mul_comm n, pow_mul]; norm_num

private def sqMap : ℝ ≃ₜ ℝ := radialPowerHomeomorph (by norm_num : (0 : ℝ) < 2)

private def perturb (n : ℕ) : ℝ ≃ₜ ℝ :=
  (sqMap.symm.trans (riseHomeo (b n) (b_pos n))).trans (Homeomorph.addLeft (w n * (3/4)))

private theorem perturb_bound (n : ℕ) (y : ℝ) : dist (perturb n y) y ≤ 2 * w n := by
  obtain ⟨x, rfl⟩ := sqMap.surjective y
  have he : sqMap x = |x| * x := by
    change radialPower 2 x = _
    norm_num [radialPower, Real.norm_eq_abs]
  simp only [perturb, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
  change dist (w n * (3/4) + rise (b n) x) (sqMap x) ≤ _
  rw [he, Real.dist_eq, rise, ← b_sq]
  rcases le_total (b n) |x| with h|h
  · rw [max_eq_right h, add_sub_cancel_right, abs_of_nonneg (by positivity)]
    nlinarith [sq_nonneg (b n)]
  rw [max_eq_left h, abs_le]
  have h' := abs_le.mp h
  have hh : |x| * |x| ≤ b n * b n :=
    mul_self_le_mul_self (abs_nonneg _) h
  have := b_pos n
  constructor <;> nlinarith [h'.1, h'.2, abs_nonneg x, le_abs_self x, neg_le_abs x]

private def changeNorm : H ≃ₜ L :=
  (mazur (by simp) (by simp)).trans (lpPerturbation perturb (by
    apply memℓp_gen
    simp only [ENNReal.toReal_one, Real.rpow_one]
    exact ((summable_geometric_of_lt_one (show (0 : ℝ) ≤ 1 / 4 by norm_num)
      (by norm_num)).mul_left 2).norm) perturb_bound (by simp))

private theorem changeNorm_apply (x : H) (n : ℕ) :
    changeNorm x n = w n * (3/4) + rise (b n) (x n) := by
  rw [changeNorm, Homeomorph.trans_apply, lpPerturbation_apply, mazur_apply]
  norm_num only [ENNReal.toReal_ofNat, ENNReal.toReal_one, div_one]
  change perturb n (sqMap (x n)) = _
  simp only [perturb, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
  rfl

private def delta (u : P) (n : ℕ) := u n - u (n+1) / 4

private theorem translated (x : H) {u : P} (hu : Tendsto u atTop (𝓝 0)) :
    (∀ᶠ n in atTop, changeNorm x n = w n * code u n) ↔
      (∀ᶠ n in atTop, x n = b n * delta u n) := by
  have hd : Tendsto (delta u) atTop (𝓝 0) := by
    simpa using! hu.sub ((hu.comp (tendsto_add_atTop_nat 1)).div_const 4)
  apply eventually_congr
  filter_upwards [hd.abs.eventually_le_const (show |(0 : ℝ)| < 1 by norm_num)] with n hn
  have he : w n * code u n = w n * (3/4) + rise (b n) (b n * delta u n) := by
    rw [rise, abs_mul, abs_of_pos (b_pos n), max_eq_left
      (mul_le_of_le_one_right (b_pos n).le hn), ← b_sq, code, delta]
    ring
  rw [changeNorm_apply, he, add_right_inj, (rise_strict (b_pos n)).injective.eq_iff]

private theorem realize [AddCommGroup X] [Module ℝ X] (q : X →ₗ[ℝ] P)
    (hq : IsEmbedding q) (hn : ∀ x, Tendsto (q x) atTop (𝓝 0))
    (hs : ∀ x : X, ∀ u : P, u =ᶠ[atTop] q x → ∃ y : X, q y = u) :
    ∃ V : Set H, IsPreHilbertSubspace V ∧ Nonempty (X ≃ₜ V) := by
  let V : Set H := {x | ∃ a : X, ∀ᶠ n in atTop, x n = b n * delta (q a) n}
  have hv : IsPreHilbertSubspace V := by
    refine ⟨⟨0, Eventually.of_forall fun n ↦ ?_⟩, ?_, ?_⟩
    · simp [delta]
    · rintro x ⟨a, ha⟩ y ⟨c, hc⟩
      refine ⟨a+c, ?_⟩
      filter_upwards [ha, hc] with n h k
      change x n + y n = _
      rw [h, k]
      simp only [map_add, delta, Pi.add_apply]
      ring
    rintro t x ⟨a, ha⟩
    refine ⟨t • a, ?_⟩
    filter_upwards [ha] with n h
    change t * x n = _
    rw [h]
    simp only [map_smul, delta, Pi.smul_apply, smul_eq_mul]
    ring
  let f : X → L := fun a ↦ enc (q a) (hn a)
  have mem (a : X) : changeNorm.symm (f a) ∈ V := by
    refine ⟨a, (translated _ (hn a)).mp ?_⟩
    rw [Homeomorph.apply_symm_apply]
    exact posn_code (hn a)
  let g : X → V := fun a ↦ ⟨_, mem a⟩
  have hg (a : X) : changeNorm (g a).val = f a := changeNorm.apply_symm_apply _
  have hi : Injective g := by
    intro a c he
    have hh := congrArg (fun x : V ↦ changeNorm x.val) he
    change changeNorm (g a).val = changeNorm (g c).val at hh
    rw [hg, hg] at hh
    exact hq.injective (enc_inj _ _ hh)
  have ho : Surjective g := by
    rintro ⟨x, a, ha⟩
    obtain ⟨v, he, hv⟩ := restore _ (hn a) ((translated _ (hn a)).mpr ha)
    obtain ⟨y, rfl⟩ := hs a v he
    exact ⟨y, Subtype.ext (changeNorm.injective ((hg y).trans (lp.ext hv)))⟩
  let e := Equiv.ofBijective g ⟨hi, ho⟩
  have hf : Continuous f := (continuous_enc hn).mpr hq.continuous
  have hc : Continuous g :=
    (changeNorm.symm.continuous.comp hf).subtype_mk mem
  have hd : Continuous e.symm := by
    apply hq.continuous_iff.mpr
    apply (continuous_enc (u := q ∘ e.symm) (fun x ↦ hn _)).mp
    have he : (fun x ↦ enc (q (e.symm x)) (hn _)) = changeNorm ∘ Subtype.val := by
      funext x
      change f (e.symm x) = changeNorm x.val
      rw [← hg]
      exact congrArg (fun x : V ↦ changeNorm x.val) (e.apply_symm_apply x)
    exact he.symm ▸ (changeNorm.continuous.comp continuous_subtypeVal)
  exact ⟨V, hv, ⟨⟨e, hc, hd⟩⟩⟩

private theorem scale [AddCommGroup X] [Module ℝ X]
    (q : X →ₗ[ℝ] P) (hq : IsEmbedding q)
    (hs : ∀ u : P, (∀ᶠ n in atTop, u n = 0) → ∃ y, q y = u)
    (hσ : IsSigmaCompactSpace X) :
    ∃ V : Set H, IsPreHilbertSubspace V ∧ Nonempty (X ≃ₜ V) := by
  obtain ⟨K, hc, hk⟩ := hσ
  have hb (n : ℕ) : ∃ C : ℝ, 0 < C ∧ ∀ x, (∃ i ≤ n, x ∈ K i) → ‖q x n‖ ≤ C := by
    have h : IsCompact (⋃ i ∈ Finset.range (n+1), K i) :=
      (Finset.range (n+1)).finite_toSet.isCompact_biUnion (fun i _ ↦ hc i)
    obtain ⟨C, hC⟩ := h.exists_bound_of_continuousOn
      ((continuous_apply n).comp hq.continuous).continuousOn
    refine ⟨max C 1, lt_of_lt_of_le zero_lt_one (le_max_right _ _), ?_⟩
    rintro x ⟨i, hi, hx⟩
    exact (hC _ (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (by omega), hx⟩)).trans
      (le_max_left _ _)
  choose C hC h using hb
  let d (n : ℕ) := b n / C n
  have hd (n : ℕ) : 0 < d n := div_pos (b_pos n) (hC n)
  let r := LinearMap.pi fun n : ℕ ↦ d n • ((LinearMap.proj n).comp q)
  have hr (x : X) (n : ℕ) : r x n = d n * q x n := rfl
  have he : IsEmbedding r := by
    have hc' : Continuous r := continuous_pi fun n ↦
      continuous_const.mul ((continuous_apply n).comp hq.continuous)
    let g : P → P := fun p n ↦ p n / d n
    have hg : Continuous g := continuous_pi fun n ↦ (continuous_apply n).div_const _
    apply IsEmbedding.of_comp hc' hg
    have : g ∘ r = ⇑q := funext fun x ↦ funext fun n ↦ mul_div_cancel_left₀ _ (hd n).ne'
    rw [this]; exact hq
  apply realize r he
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ j, K j by rw [hk]; trivial)
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero' (Eventually.of_forall fun _ ↦ norm_nonneg _)
      _ (show Tendsto b atTop (𝓝 0) from
        tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
    filter_upwards [eventually_ge_atTop i] with n hn
    rw [hr, norm_mul, Real.norm_of_nonneg (hd n).le]
    exact (mul_le_mul_of_nonneg_left (h n x ⟨i, hn, hi⟩) (hd n).le).trans
      (div_mul_cancel₀ _ (hC n).ne').le
  intro x u hu
  let v (n : ℕ) := (u n - r x n) / d n
  have hv : ∀ᶠ n in atTop, v n = 0 := by
    filter_upwards [hu] with n hn
    simp [v, hn]
  obtain ⟨y, hy⟩ := hs v hv
  refine ⟨y + x, ?_⟩
  funext n
  rw [map_add, Pi.add_apply, hr y, hy, show v n = _ from rfl, mul_div_cancel₀ _ (hd n).ne',
    sub_add_cancel]

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private def resid (f : ℕ → X →ₗ[ℝ] ℝ) (v : ℕ → X) : ℕ → X →ₗ[ℝ] X
  | 0 => LinearMap.id
  | n + 1 => resid f v n - ((f n).comp (resid f v n)).smulRight (v n)

/- Eliminate earlier coordinates at each step to obtain all finitely supported sequences. -/
private theorem normalize (f : ℕ → X →ₗ[ℝ] ℝ) (hf : IsEmbedding (LinearMap.pi f))
    (hi : LinearIndependent ℝ f) (hσ : IsSigmaCompactSpace X) :
    ∃ V : Set H, IsPreHilbertSubspace V ∧ Nonempty (X ≃ₜ V) := by
  have hex (n : ℕ) : ∃ x : X, ∀ i ≤ n, f i x = if i = n then 1 else 0 := by
    obtain ⟨x, hx⟩ := surjective_pi_of_linearIndependent
      (hi.comp (fun i : Fin (n+1) ↦ i.val) Fin.val_injective)
      (fun i ↦ if i.val = n then 1 else 0)
    exact ⟨x, fun i h ↦ congrFun hx ⟨i, by omega⟩⟩
  choose v hv using hex
  let q := LinearMap.pi (fun n ↦ (f n).comp (resid f v n))
  have hq (x : X) (n : ℕ) : q x n = f n (resid f v n x) := rfl
  have recu (x : X) (n : ℕ) : resid f v (n+1) x = resid f v n x - q x n • v n := rfl
  have hc (n : ℕ) : Continuous (f n) := (continuous_apply n).comp hf.continuous
  have hcont (n : ℕ) : Continuous (resid f v n) := by
    induction n with
    | zero => exact continuous_id
    | succ n ih => exact ih.sub (((hc n).comp ih).smul continuous_const)
  have he : IsEmbedding q := by
    let g : P → P := fun u n ↦ u n + ∑ i ∈ Finset.range n, u i * f n (v i)
    have hg : Continuous g := continuous_pi fun n ↦
      (continuous_apply n).add (continuous_finsetSum _ (fun i _ ↦
        (continuous_apply i).mul continuous_const))
    apply IsEmbedding.of_comp (continuous_pi fun n ↦ (hc n).comp (hcont n)) hg
    have aux (x : X) (i n : ℕ) :
        f i (resid f v n x) + ∑ j ∈ Finset.range n, q x j * f i (v j) = f i x := by
      induction n with
      | zero => simp [resid]
      | succ n ih =>
        rw [recu, map_sub, map_smul, smul_eq_mul, Finset.sum_range_succ]
        linarith
    have : g ∘ q = ⇑(LinearMap.pi f) := funext fun x ↦ funext fun i ↦ aux x i i
    change IsEmbedding (g ∘ q)
    rw [this]
    exact hf
  have hδ (i n : ℕ) : q (v i) n = if n = i then 1 else 0 := by
    have hres (k : ℕ) : resid f v k (v i) = if k ≤ i then v i else 0 := by
      induction k with
      | zero => simp [resid]
      | succ k ih =>
        rw [recu, hq, ih]
        rcases lt_trichotomy k i with h|rfl|h
        · rw [ite_eq_left h.le, ite_eq_left (show k+1 ≤ i by omega), hv _ _ h.le, ite_eq_right h.ne,
            zero_smul, sub_zero]
        · simp [hv]
        · rw [ite_eq_right h.not_ge, ite_eq_right (by omega), map_zero, zero_smul, sub_zero]
    rw [hq, hres]
    split
    next h => exact hv i n h
    next h => rw [map_zero, ite_eq_right (by omega)]
  apply scale q he _ hσ
  intro u hu
  obtain ⟨N, hN⟩ := eventually_atTop.mp hu
  refine ⟨∑ i ∈ Finset.range N, u i • v i, ?_⟩
  funext n
  rw [map_sum, Finset.sum_apply]
  simp only [map_smul, Pi.smul_apply, smul_eq_mul, hδ, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq, Finset.mem_range]
  split
  · rfl
  next h => exact (hN n (by omega)).symm

private theorem subspace (E : Submodule ℝ P) (hσ : IsSigmaCompactSpace E) :
    ∃ V : Set H, IsPreHilbertSubspace V ∧ Nonempty (E ≃ₜ V) := by
  by_cases h : FiniteDimensional ℝ E
  · let A := WeakHilbert.block (Module.finrank ℝ E)
    let e : E ≃L[ℝ] A := ContinuousLinearEquiv.ofFinrankEq
      (WeakHilbert.finrank_block _).symm
    exact ⟨A, ⟨A.zero_mem, fun _ hx _ hy ↦ A.add_mem hx hy,
      fun t _ hx ↦ A.smul_mem t hx⟩, ⟨e.toHomeomorph⟩⟩
  let f : ℕ → E →ₗ[ℝ] ℝ := fun n ↦ (LinearMap.proj n).comp E.subtype
  obtain ⟨B, hb, he, hi⟩ := exists_linearIndependent ℝ (range f)
  let q := LinearMap.pi (fun i : B ↦ i.val)
  have hc : Continuous q := by
    refine continuous_pi fun i ↦ ?_
    obtain ⟨n, hn⟩ := hb i.property
    change Continuous (⇑i.val)
    rw [← hn]
    exact (continuous_apply n).comp continuous_subtypeVal
  have hf (n : ℕ) : f n ∈ Submodule.span ℝ B := by
    rw [he]
    exact Submodule.subset_span (mem_range_self n)
  choose g hg hgf using fun n ↦ Frechet.recover_coordinate B (hf n)
  have hq : IsEmbedding q := by
    apply IsEmbedding.of_comp hc (continuous_pi hg)
    have heq : (fun u n ↦ g n u) ∘ q = (Subtype.val : E → P) :=
      funext fun x ↦ funext fun n ↦ hgf n x
    rw [heq]
    exact IsEmbedding.subtypeVal
  have : Countable B := ((countable_range f).mono hb).to_subtype
  have : Infinite B := by
    refine ⟨fun hB ↦ h ?_⟩
    let := Fintype.ofFinite B
    exact FiniteDimensional.of_injective q hq.injective
  obtain ⟨e⟩ : Nonempty (ℕ ≃ B) := nonempty_equiv_of_countable
  exact normalize (fun n ↦ (e n).val)
    ((Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e).symm.isEmbedding.comp hq)
    (hi.comp e e.injective) hσ

/-- Bessaga and Dobrowolski's realization theorem in the case of a linear subspace
of a countable power of the real line (TBE-OP-2279). -/
public theorem proved : DobrowolskiMogilskiSigmaCompactSubspaceRInfinityHomeoPreHilbert := by
  rintro E ⟨h₀, h₁, h₂⟩ hσ
  let A : Submodule ℝ P := {
    carrier := E
    zero_mem' := h₀
    add_mem' := fun hx hy ↦ h₁ _ hx _ hy
    smul_mem' := fun t _ hx ↦ h₂ t _ hx }
  exact subspace A hσ

end TopologyByExample.OpenProblems.Resolved.TbeOp2279
