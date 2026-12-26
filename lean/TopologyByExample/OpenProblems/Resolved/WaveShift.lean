/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ZigzagWave
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Algebra.Order.Floor.Defs
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Order.Monotone.Union
import Mathlib.Tactic

/-!
# The wave on the half-line and its shift

The map `wave` is the concatenation of the paths `zig (level i)`, where the numbers `level i` are
`2 ^ j / (1 + 2 ^ j)` and `j` runs through `-m, …, m` for `m = 0, 1, 2, …`. There is a
homeomorphism `θ` such that `twist (wave s) - wave (θ s)` tends to zero as `s` tends to infinity:
inside a block this difference is zero, and at the end of a block the levels are close to `0` or
to `1`, where the paths `zig` agree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

@[expose] public noncomputable section

/-- The number `2 ^ j / (1 + 2 ^ j)`. -/
def ex (j : ℤ) : ℝ := 2 ^ j / (1 + 2 ^ j)

/-- The exponents run through `-m, …, m` for `m = 0, 1, 2, …`. -/
def expo (i : ℕ) : ℤ := i - (Nat.sqrt i) ^ 2 - Nat.sqrt i

/-- The concatenation of the paths `zig (ex (expo i))`. -/
def wave (s : ℝ) : ℝ := zig (ex (expo ⌊s / 12⌋₊)) (s - 12 * ⌊s / 12⌋₊)

end

public section

theorem ex_pos (j : ℤ) : 0 < ex j := by unfold ex; positivity

theorem ex_lt_one (j : ℤ) : ex j < 1 := by
  have : (0 : ℝ) < 2 ^ j := by positivity
  rw [ex, div_lt_one (by positivity)]; linarith

theorem twist_ex (j : ℤ) : twist (ex j) = ex (j + 1) := by
  have h : (0 : ℝ) < 2 ^ j := by positivity
  rw [twist_of_nonneg (ex_pos j).le, ex, ex, zpow_add_one₀ (by norm_num)]
  generalize (2 : ℝ) ^ j = a at *
  field_simp
  ring

theorem ex_zero : ex 0 = 1 / 2 := by norm_num [ex]

theorem ex_cases (j : ℤ) : ex j ≤ 1 / 3 ∨ 1 / 2 ≤ ex j := by
  have h : (0 : ℝ) < 2 ^ j := by positivity
  rcases le_or_gt 0 j with hj | hj
  · right
    have : (1 : ℝ) ≤ 2 ^ j := one_le_zpow₀ (by norm_num) hj
    rw [ex, div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
  · left
    have : (2 : ℝ) ^ j ≤ 2 ^ (-1 : ℤ) := zpow_le_zpow_right₀ (by norm_num) (by omega)
    norm_num at this
    rw [ex, div_le_div_iff₀ (by positivity) (by norm_num)]; linarith

theorem ex_le (m : ℕ) : ex (-(m : ℤ)) ≤ 1 / (m + 1) := by
  have h : (0 : ℝ) < 2 ^ m := by positivity
  have h2 : (m : ℝ) + 1 ≤ 2 ^ m := by exact_mod_cast Nat.lt_two_pow_self (n := m)
  rw [ex, zpow_neg, zpow_natCast, div_le_div_iff₀ (by positivity) (by positivity)]
  have : ((2 : ℝ) ^ m)⁻¹ * (m + 1) ≤ 1 := by
    rw [inv_mul_le_iff₀ h]; linarith
  have : 0 < ((2 : ℝ) ^ m)⁻¹ := by positivity
  linarith

theorem le_ex (m : ℕ) : 1 - ex m ≤ 1 / (m + 1) := by
  have h : (0 : ℝ) < 2 ^ m := by positivity
  have h2 : (m : ℝ) + 1 ≤ 2 ^ m := by exact_mod_cast Nat.lt_two_pow_self (n := m)
  have : 1 - ex m = 1 / (1 + 2 ^ m) := by rw [ex, zpow_natCast]; field_simp; ring
  rw [this]
  exact one_div_le_one_div_of_le (by positivity) (by linarith)

/-- The exponent `0` occurs after each stage. -/
theorem exists_expo_zero (n : ℕ) : ∃ i, n ≤ i ∧ expo i = 0 := by
  have h : Nat.sqrt (n ^ 2 + n) = n := by
    symm
    rw [Nat.eq_sqrt']; constructor <;> nlinarith
  refine ⟨n ^ 2 + n, by nlinarith, ?_⟩
  rw [expo, h]; push_cast; ring

theorem expo_succ (i : ℕ) : expo (i + 1) = expo i + 1 ∨
    (expo i = Nat.sqrt i ∧ expo (i + 1) = -((Nat.sqrt i + 1 : ℕ) : ℤ)) := by
  have h1 := Nat.sqrt_le' i
  have h2 := Nat.lt_succ_sqrt' i
  rcases Nat.lt_or_ge (i + 1) ((Nat.sqrt i + 1) ^ 2) with h | h
  · left
    have h3 : Nat.sqrt (i + 1) = Nat.sqrt i := by
      symm
      rw [Nat.eq_sqrt']
      exact ⟨by omega, h⟩
    rw [expo, expo, h3]; push_cast; ring
  · right
    have h3 : i + 1 = (Nat.sqrt i + 1) ^ 2 := le_antisymm h2 h
    have h4 : Nat.sqrt (i + 1) = Nat.sqrt i + 1 := by rw [h3, Nat.sqrt_eq']
    have h5 : (i : ℤ) + 1 = (Nat.sqrt i + 1) ^ 2 := by exact_mod_cast h3
    constructor
    · rw [expo]; linarith
    · rw [expo, h4]; push_cast; linarith

theorem wave_add (i : ℕ) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 12) :
    wave (12 * i + t) = zig (ex (expo i)) t := by
  rcases h1.eq_or_lt with rfl | h1
  · have : ⌊(12 * (i : ℝ) + 12) / 12⌋₊ = i + 1 := by
      rw [show (12 * (i : ℝ) + 12) / 12 = ((i + 1 : ℕ) : ℝ) by push_cast; ring, Nat.floor_natCast]
    rw [wave, this, show 12 * (i : ℝ) + 12 - 12 * ((i + 1 : ℕ) : ℝ) = 0 by push_cast; ring,
      zig_zero (ex_lt_one _).le, zig_twelve (ex_pos _).le]
  · have : ⌊(12 * (i : ℝ) + t) / 12⌋₊ = i := by
      rw [Nat.floor_eq_iff (by positivity)]
      constructor
      · rw [le_div_iff₀ (by norm_num)]; linarith
      · rw [div_lt_iff₀ (by norm_num)]; linarith
    rw [wave, this, add_sub_cancel_left]

theorem exists_block {s : ℝ} (hs : 0 ≤ s) : ∃ (i : ℕ) (t : ℝ), 0 ≤ t ∧ t < 12 ∧ s = 12 * i + t := by
  have h1 := Nat.floor_le (div_nonneg hs (by norm_num : (0 : ℝ) ≤ 12))
  have h2 := Nat.lt_floor_add_one (s / 12)
  rw [le_div_iff₀ (by norm_num)] at h1
  rw [div_lt_iff₀ (by norm_num)] at h2
  exact ⟨⌊s / 12⌋₊, s - 12 * ⌊s / 12⌋₊, by linarith, by linarith, by ring⟩

theorem wave_mem {s : ℝ} (hs : 0 ≤ s) : wave s ∈ Icc (-1 : ℝ) 1 := by
  obtain ⟨i, t, h0, h1, rfl⟩ := exists_block hs
  rw [wave_add i h0 h1.le]
  exact zig_mem (ex_pos _).le (ex_lt_one _).le h0 h1.le

private theorem continuous_zig_right {e : ℝ} (h0 : 0 ≤ e) (h1 : e ≤ 1) : Continuous (zig e) :=
  continuous_zig.comp (Continuous.prodMk_right (⟨e, h0, h1⟩ : Icc (0 : ℝ) 1))

private theorem continuous_of_blocks {f : ℝ → ℝ} (h0 : ContinuousOn f (Iic 12))
    (h : ∀ n : ℕ, 1 ≤ n → ContinuousOn f (Icc (12 * n) (12 * n + 12))) : Continuous f := by
  have key (n : ℕ) : ContinuousOn f (Iic (12 * n + 12)) := by
    induction n with
    | zero => simpa using h0
    | succ n ih =>
      have h2 := h (n + 1) (by omega)
      rw [show 12 * ((n + 1 : ℕ) : ℝ) = 12 * n + 12 by push_cast; ring] at h2 ⊢
      rw [← Iic_union_Icc_eq_Iic (a := 12 * (n : ℝ) + 12) (by linarith)]
      exact ih.union_of_isClosed h2 isClosed_Iic isClosed_Icc
  refine continuous_iff_continuousAt.2 fun s ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_gt s
  exact (key n).continuousAt (Iic_mem_nhds (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]))

theorem continuous_wave : Continuous wave := by
  refine continuous_of_blocks ?_ fun n _ ↦ ?_
  · refine (continuous_zig_right (ex_pos (expo 0)).le (ex_lt_one (expo 0)).le).continuousOn.congr
      fun s hs ↦ ?_
    rcases le_or_gt 0 s with h | h
    · simpa using wave_add 0 h hs
    · have : ⌊s / 12⌋₊ = 0 := Nat.floor_of_nonpos (by linarith)
      rw [wave, this]; simp
  · refine ((continuous_zig_right (ex_pos (expo n)).le (ex_lt_one (expo n)).le).comp
      (by fun_prop : Continuous fun s : ℝ ↦ s - 12 * n)).continuousOn.congr fun s hs ↦ ?_
    have := wave_add n (t := s - 12 * n) (by linarith [hs.1]) (by linarith [hs.2])
    rw [add_sub_cancel] at this
    exact this

private theorem strictMono_of_blocks {f : ℝ → ℝ} (h0 : StrictMonoOn f (Iic 12))
    (h : ∀ n : ℕ, 1 ≤ n → StrictMonoOn f (Icc (12 * n) (12 * n + 12))) : StrictMono f := by
  have key (n : ℕ) : StrictMonoOn f (Iic (12 * n + 12)) := by
    induction n with
    | zero => simpa using h0
    | succ n ih =>
      have h2 := h (n + 1) (by omega)
      rw [show 12 * ((n + 1 : ℕ) : ℝ) = 12 * n + 12 by push_cast; ring] at h2 ⊢
      rw [← Iic_union_Icc_eq_Iic (a := 12 * (n : ℝ) + 12) (by linarith)]
      exact StrictMonoOn.union ih h2 isGreatest_Iic (isLeast_Icc (by linarith))
  intro s t hst
  obtain ⟨n, hn⟩ := exists_nat_gt t
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  exact key n (mem_Iic.2 (by linarith)) (mem_Iic.2 (by linarith)) hst

/-- A homeomorphism of the line which maps the block with number `i` to the next one. -/
private theorem exists_theta : ∃ θ : ℝ ≃ₜ ℝ, StrictMono θ ∧ θ 0 = 0 ∧
    ∀ i : ℕ, 1 ≤ i → ∀ t ∈ Icc (0 : ℝ) 12, ∃ r ∈ Icc (0 : ℝ) 12,
      θ (12 * i + t) = 12 * ((i + 1 : ℕ) : ℝ) + r ∧
      twist (zig (ex (expo i)) t) = zig (ex (expo i + 1)) r := by
  choose τ hc hm h0 h12 hτ using fun i : ℕ ↦
    exists_reparam (ex_pos (expo i)).le (ex_lt_one (expo i)).le
  let f : ℝ → ℝ := fun s ↦
    if s ≤ 12 then 2 * s else 12 * (⌊s / 12⌋₊ + 1) + τ ⌊s / 12⌋₊ (s - 12 * ⌊s / 12⌋₊)
  have hf0 : EqOn f (fun s ↦ 2 * s) (Iic 12) := fun s hs ↦ ite_eq_left hs
  have hfb (i : ℕ) (hi : 1 ≤ i) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 12) :
      f (12 * i + t) = 12 * ((i + 1 : ℕ) : ℝ) + τ i t := by
    have hi' : (1 : ℝ) ≤ i := by exact_mod_cast hi
    rcases le_or_gt (12 * i + t) 12 with h | h
    · have e1 : t = 0 := le_antisymm (by linarith) ht.1
      have e2 : (i : ℝ) = 1 := le_antisymm (by linarith [ht.1]) hi'
      have e3 : i = 1 := by exact_mod_cast e2
      subst e3
      rw [hf0 h, e1, h0]; norm_num
    · change (if _ then _ else _) = _
      rw [ite_eq_right (not_le.2 h)]
      rcases ht.2.eq_or_lt with h1 | h1
      · have : ⌊(12 * (i : ℝ) + t) / 12⌋₊ = i + 1 := by
          rw [h1, show (12 * (i : ℝ) + 12) / 12 = ((i + 1 : ℕ) : ℝ) by push_cast; ring,
            Nat.floor_natCast]
        rw [this, h1, h12, show 12 * (i : ℝ) + 12 - 12 * ((i + 1 : ℕ) : ℝ) = 0 by push_cast; ring,
          h0]
        push_cast; ring
      · have : ⌊(12 * (i : ℝ) + t) / 12⌋₊ = i := by
          rw [Nat.floor_eq_iff (by linarith [ht.1, div_nonneg (add_nonneg (by positivity :
            (0 : ℝ) ≤ 12 * i) ht.1) (by norm_num : (0 : ℝ) ≤ 12)])]
          constructor
          · rw [le_div_iff₀ (by norm_num)]; linarith [ht.1]
          · rw [div_lt_iff₀ (by norm_num)]; linarith
        rw [this, add_sub_cancel_left]; push_cast; ring
  have hfb' (i : ℕ) (hi : 1 ≤ i) : EqOn f
      (fun s ↦ 12 * ((i + 1 : ℕ) : ℝ) + τ i (s - 12 * i)) (Icc (12 * i) (12 * i + 12)) := by
    intro s hs
    have := hfb i hi (s - 12 * i) ⟨by linarith [hs.1], by linarith [hs.2]⟩
    rwa [add_sub_cancel] at this
  have hmap (i : ℕ) : MapsTo (fun s : ℝ ↦ s - 12 * i) (Icc (12 * i) (12 * i + 12)) (Icc 0 12) :=
    fun s hs ↦ ⟨by linarith [hs.1], by linarith [hs.2]⟩
  have hfc : Continuous f := by
    refine continuous_of_blocks ((by fun_prop : Continuous fun s : ℝ ↦ 2 * s).continuousOn.congr
      hf0) fun i hi ↦ ContinuousOn.congr ?_ (hfb' i hi)
    exact continuousOn_const.add ((hc i).comp (by fun_prop) (hmap i))
  have hfm : StrictMono f := by
    refine strictMono_of_blocks ?_ fun i hi ↦ ?_
    · intro s hs t ht hst
      rw [hf0 hs, hf0 ht]
      change 2 * s < 2 * t
      linarith
    · intro s hs t ht hst
      rw [hfb' i hi hs, hfb' i hi ht]
      have := hm i (hmap i hs) (hmap i ht) (by change s - _ < t - _; linarith)
      change _ + τ i (s - 12 * i) < _ + τ i (t - 12 * i)
      linarith
  have hfs : Function.Surjective f := by
    refine hfc.surjective ?_ ?_
    · refine tendsto_atTop.2 fun b ↦ ?_
      obtain ⟨n, hn⟩ := exists_nat_gt b
      filter_upwards [eventually_ge_atTop (12 * ((n + 1 : ℕ) : ℝ) + 0)] with s hs
      refine le_trans ?_ (hfm.monotone hs)
      rw [hfb (n + 1) (by omega) 0 (by simp), h0]
      push_cast
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    · refine tendsto_atBot.2 fun b ↦ ?_
      filter_upwards [eventually_le_atBot (min 0 b)] with s hs
      have h1 : s ≤ 0 := hs.trans (min_le_left _ _)
      have h2 : s ≤ b := hs.trans (min_le_right _ _)
      rw [hf0 (by linarith : s ≤ 12)]
      change 2 * s ≤ b
      linarith
  refine ⟨(hfm.orderIsoOfSurjective f hfs).toHomeomorph, hfm, ?_, fun i hi t ht ↦ ?_⟩
  · change f 0 = 0
    rw [hf0 (by norm_num : (0 : ℝ) ≤ 12)]; norm_num
  · refine ⟨τ i t, ?_, hfb i hi t ht, ?_⟩
    · have h1 := (hm i).monotoneOn (left_mem_Icc.2 (by norm_num)) ht ht.1
      have h2 := (hm i).monotoneOn ht (right_mem_Icc.2 (by norm_num)) ht.2
      rw [h0] at h1
      rw [h12] at h2
      exact ⟨h1, h2⟩
    · rw [hτ i t ht, twist_ex]

private theorem zig_close {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ a b : ℝ, 0 ≤ a → a < δ → a ≤ 1 →
    0 ≤ b → b ≤ 1 → 1 - b < δ → ∀ r ∈ Icc (0 : ℝ) 12, |zig b r - zig a r| < ε := by
  have hK : IsCompact ((univ : Set (Icc (0 : ℝ) 1)) ×ˢ Icc (0 : ℝ) 12) :=
    isCompact_univ.prod isCompact_Icc
  have hu := hK.uniformContinuousOn_of_continuous continuous_zig.continuousOn
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuousOn_iff.1 hu (ε / 2) (by positivity)
  refine ⟨δ, hδ, fun a b ha haδ ha1 hb hb1 hbδ r hr ↦ ?_⟩
  have h1 := h (⟨a, ha, ha1⟩, r) ⟨mem_univ _, hr⟩ (⟨0, le_rfl, zero_le_one⟩, r) ⟨mem_univ _, hr⟩ (by
    rw [Prod.dist_eq, dist_self, Subtype.dist_eq, Real.dist_eq]
    simpa [abs_of_nonneg ha, hδ] using haδ)
  have h2 := h (⟨b, hb, hb1⟩, r) ⟨mem_univ _, hr⟩ (⟨1, zero_le_one, le_rfl⟩, r) ⟨mem_univ _, hr⟩ (by
    rw [Prod.dist_eq, dist_self, Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
    simpa [abs_of_nonneg (sub_nonneg.2 hb1), hδ] using hbδ)
  simp only [Real.dist_eq] at h1 h2
  rw [zig_zero_eq_one hr.1] at h1
  rw [abs_sub_lt_iff] at *
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- The map `twist` is, up to a reparametrisation of the wave, close to the identity. -/
theorem exists_shift : ∃ θ : ℝ ≃ₜ ℝ, StrictMono θ ∧ θ 0 = 0 ∧
    Tendsto (fun s ↦ twist (wave s) - wave (θ s)) atTop (𝓝 0) := by
  obtain ⟨θ, hm, h0, h⟩ := exists_theta
  refine ⟨θ, hm, h0, Metric.tendsto_atTop.2 fun ε hε ↦ ?_⟩
  obtain ⟨δ, hδ, hz⟩ := zig_close hε
  obtain ⟨m, hm'⟩ := exists_nat_one_div_lt hδ
  refine ⟨12 * ((m ^ 2 + 1 : ℕ) : ℝ), fun s hs ↦ ?_⟩
  have hs0 : 0 ≤ s := le_trans (by positivity) hs
  obtain ⟨i, t, ht0, ht1, rfl⟩ := exists_block hs0
  have hi : m ^ 2 + 1 ≤ i := by
    have : ((m ^ 2 + 1 : ℕ) : ℝ) < ((i + 1 : ℕ) : ℝ) := by push_cast at hs ⊢; linarith
    have : m ^ 2 + 1 < i + 1 := by exact_mod_cast this
    omega
  obtain ⟨r, hr, h1, h2⟩ := h i (by omega) t ⟨ht0, ht1.le⟩
  rw [h1, wave_add i ht0 ht1.le, wave_add (i + 1) hr.1 hr.2, h2, dist_zero_right,
    Real.norm_eq_abs]
  rcases expo_succ i with h3 | ⟨h3, h4⟩
  · rw [h3, sub_self, abs_zero]; exact hε
  · have h5 : m ≤ Nat.sqrt i := Nat.le_sqrt'.2 (by omega)
    have h6 : (1 : ℝ) / (((Nat.sqrt i + 1 : ℕ) : ℝ) + 1) < δ := by
      refine lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) ?_) hm'
      have : (m : ℝ) ≤ Nat.sqrt i := by exact_mod_cast h5
      push_cast; linarith
    rw [h4, h3, show ((Nat.sqrt i : ℕ) : ℤ) + 1 = ((Nat.sqrt i + 1 : ℕ) : ℤ) by push_cast; rfl]
    exact hz _ _ (ex_pos _).le ((ex_le _).trans_lt h6) (ex_lt_one _).le (ex_pos _).le
      (ex_lt_one _).le ((le_ex _).trans_lt h6) r hr

end

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
