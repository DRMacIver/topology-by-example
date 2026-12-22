/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Phase
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Data.Nat.Pairing

/-!
# One step of a slowly varying lift

Let `w` be a sequence in a compact uniform space whose consecutive terms become close, `d` a
continuous function and `G` a `[0, 1]`-valued function continuous wherever `d` is positive. We
build a `[0, 1]`-valued sequence `t` with consecutive differences tending to zero which agrees
with `G ∘ w` eventually wherever `d ∘ w` stays away from zero, and which takes both values `0`
and `1` infinitely often along each of countably many sets on which `d ∘ w` tends to zero.

The new value is `λ G + (1 - λ) h`, where `λ` cuts off at the scale `1 / ψ` of a slowly growing
`ψ`, and `h` interpolates `0` and `1` between sparse points of the given sets.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Filter Topology Set Uniformity

namespace TopologyByExample.ConnectedEfimov

noncomputable section

/-- Truncation to the unit interval. -/
@[expose] public def clamp (x : ℝ) : ℝ := max (min 1 x) 0

public theorem clamp_mem (x : ℝ) : clamp x ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_right _ _, max_le (min_le_left _ _) zero_le_one⟩

public theorem abs_clamp_sub_le (x y : ℝ) : |clamp x - clamp y| ≤ |x - y| := by
  refine (abs_max_sub_max_le_abs _ _ _).trans ((abs_min_sub_min_le_max _ _ _ _).trans ?_)
  simp

public theorem clamp_of_one_le {x : ℝ} (h : 1 ≤ x) : clamp x = 1 := by
  simp [clamp, min_eq_left h]

public theorem clamp_of_nonpos {x : ℝ} (h : x ≤ 0) : clamp x = 0 := by
  simp [clamp, max_eq_right ((min_le_right 1 x).trans h)]

public theorem pos_of_clamp_pos {x : ℝ} (h : 0 < clamp x) : 0 < x := by
  by_contra hx
  rw [clamp_of_nonpos (not_lt.mp hx)] at h
  exact lt_irrefl _ h

private theorem frequently_of_forall {A : Set ℕ} {p : ℕ → Prop}
    (h : ∀ B, ∃ n, B ≤ n ∧ n ∈ A ∧ p n) : ∃ᶠ n in atTop ⊓ 𝓟 A, p n := by
  rw [(atTop_basis.inf_principal A).frequently_iff]
  intro B _
  obtain ⟨n, hn, hA, hp⟩ := h B
  exact ⟨n, ⟨hn, hA⟩, hp⟩

/-- The increment of `clamp (2 δ ψ - 1) G + (1 - clamp (2 δ ψ - 1)) h` in one step. -/
private theorem incr_bound {k : ℕ} (hk : 1 ≤ k) {δ0 δ1 ψ0 ψ1 G0 G1 h0 h1 c : ℝ}
    (hδ : |δ1 - δ0| ≤ 1 / ((k : ℝ) + 1) ^ 3) (hd0 : 0 ≤ δ0 ∧ δ0 ≤ 1)
    (hψ0 : 0 ≤ ψ0) (hψlt : ψ0 < k + 1) (hψ1 : ψ0 ≤ ψ1) (hψ1' : ψ1 ≤ ψ0 + 1 / ((k : ℝ) + 1))
    (hG : 1 / (2 * ((k : ℝ) + 1)) ≤ δ0 → |G1 - G0| ≤ 1 / ((k : ℝ) + 1))
    (hG1 : G1 ∈ Icc (0 : ℝ) 1) (hh1 : h1 ∈ Icc (0 : ℝ) 1) (hhd : |h1 - h0| ≤ c) :
    |(clamp (2 * δ1 * ψ1 - 1) * G1 + (1 - clamp (2 * δ1 * ψ1 - 1)) * h1) -
      (clamp (2 * δ0 * ψ0 - 1) * G0 + (1 - clamp (2 * δ0 * ψ0 - 1)) * h0)| ≤
      7 / ((k : ℝ) + 1) + c := by
  set l0 := clamp (2 * δ0 * ψ0 - 1) with hl0
  set l1 := clamp (2 * δ1 * ψ1 - 1)
  have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hψd : |ψ1 - ψ0| ≤ 1 / ((k : ℝ) + 1) := by
    rw [abs_of_nonneg (by linarith)]; linarith
  have hlamd : |l1 - l0| ≤ 4 / ((k : ℝ) + 1) := by
    refine (abs_clamp_sub_le _ _).trans ?_
    have e : (2 * δ1 * ψ1 - 1) - (2 * δ0 * ψ0 - 1) =
        2 * ((δ1 - δ0) * ψ1) + 2 * (δ0 * (ψ1 - ψ0)) := by ring
    rw [e]
    have a1 : |(δ1 - δ0) * ψ1| ≤ 1 / ((k : ℝ) + 1) := by
      rw [abs_mul, abs_of_nonneg (show 0 ≤ ψ1 by linarith)]
      have hψ2 : ψ1 ≤ (k : ℝ) + 2 := by
        have : 1 / ((k : ℝ) + 1) ≤ 1 := by
          rw [div_le_one hk1]; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
        linarith
      calc |δ1 - δ0| * ψ1 ≤ 1 / ((k : ℝ) + 1) ^ 3 * ((k : ℝ) + 2) :=
            mul_le_mul hδ hψ2 (by linarith) (by positivity)
        _ ≤ 1 / ((k : ℝ) + 1) := by
            rw [div_mul_eq_mul_div, one_mul, div_le_div_iff₀ (by positivity) hk1]
            have hkr : (1 : ℝ) ≤ k := by exact_mod_cast hk
            have : 0 ≤ ((k : ℝ) + 1) * ((k : ℝ) ^ 2 + k - 1) :=
              mul_nonneg (by positivity) (by nlinarith)
            nlinarith
    have a2 : |δ0 * (ψ1 - ψ0)| ≤ 1 / ((k : ℝ) + 1) := by
      rw [abs_mul, abs_of_nonneg hd0.1]
      calc δ0 * |ψ1 - ψ0| ≤ 1 * (1 / ((k : ℝ) + 1)) :=
            mul_le_mul hd0.2 hψd (abs_nonneg _) zero_le_one
        _ = 1 / ((k : ℝ) + 1) := one_mul _
    calc |2 * ((δ1 - δ0) * ψ1) + 2 * (δ0 * (ψ1 - ψ0))|
        ≤ |2 * ((δ1 - δ0) * ψ1)| + |2 * (δ0 * (ψ1 - ψ0))| := abs_add_le _ _
      _ = 2 * |(δ1 - δ0) * ψ1| + 2 * |δ0 * (ψ1 - ψ0)| := by
          rw [abs_mul (2 : ℝ), abs_mul (2 : ℝ), abs_two]
      _ ≤ 4 / ((k : ℝ) + 1) := by
          have : 4 / ((k : ℝ) + 1) = 2 * (1 / ((k : ℝ) + 1)) + 2 * (1 / ((k : ℝ) + 1)) := by
            ring
          rw [this]; linarith
  have hlam0 := clamp_mem (2 * δ0 * ψ0 - 1)
  have hGd : l0 * |G1 - G0| ≤ 1 / ((k : ℝ) + 1) := by
    by_cases hl : l0 = 0
    · rw [hl, zero_mul]; positivity
    have hlpos : 0 < l0 := lt_of_le_of_ne hlam0.1 (Ne.symm hl)
    have h2 : 0 < 2 * δ0 * ψ0 - 1 := pos_of_clamp_pos hlpos
    have hδlow : 1 / (2 * ((k : ℝ) + 1)) ≤ δ0 := by
      rw [div_le_iff₀ (by positivity)]
      nlinarith
    calc l0 * |G1 - G0| ≤ 1 * (1 / ((k : ℝ) + 1)) :=
          mul_le_mul hlam0.2 (hG hδlow) (abs_nonneg _) zero_le_one
      _ = 1 / ((k : ℝ) + 1) := one_mul _
  have e : (l1 * G1 + (1 - l1) * h1) - (l0 * G0 + (1 - l0) * h0) =
      (l1 - l0) * (G1 - h1) + l0 * (G1 - G0) + (1 - l0) * (h1 - h0) := by ring
  rw [e]
  have b1 : |G1 - h1| ≤ 1 := by
    rw [abs_le]; constructor <;> linarith [hG1.1, hG1.2, hh1.1, hh1.2]
  obtain ⟨l0a, l0b⟩ := hlam0
  calc |(l1 - l0) * (G1 - h1) + l0 * (G1 - G0) + (1 - l0) * (h1 - h0)|
      ≤ |(l1 - l0) * (G1 - h1)| + |l0 * (G1 - G0)| + |(1 - l0) * (h1 - h0)| :=
        abs_add_three _ _ _
    _ ≤ 4 / ((k : ℝ) + 1) * 1 + 1 / ((k : ℝ) + 1) + 1 * c := by
        have hc : 0 ≤ c := (abs_nonneg _).trans hhd
        gcongr
        · rw [abs_mul]; exact mul_le_mul hlamd b1 (abs_nonneg _) (by positivity)
        · rw [abs_mul, abs_of_nonneg l0a]; exact hGd
        · rw [abs_mul, abs_of_nonneg (by linarith)]
          exact mul_le_mul (by linarith) hhd (abs_nonneg _) zero_le_one
    _ ≤ 7 / ((k : ℝ) + 1) + c := by
        have : 0 ≤ 1 / ((k : ℝ) + 1) := by positivity
        have : 7 / ((k : ℝ) + 1) = 4 / ((k : ℝ) + 1) + 3 * (1 / ((k : ℝ) + 1)) := by ring
        linarith

/-- One step of the slowly varying lift. -/
public theorem slow_step {α : Type*} [UniformSpace α] [CompactSpace α]
    {w : ℕ → α} (hw : Tendsto (fun n ↦ (w n, w (n + 1))) atTop (𝓤 α))
    {d : α → ℝ} (hd : Continuous d) (hd1 : ∀ x, 0 ≤ d x ∧ d x ≤ 1)
    {G : α → ℝ} (hG : ∀ x, 0 < d x → ContinuousAt G x) (hG01 : ∀ x, G x ∈ Icc (0 : ℝ) 1)
    {S : Set (Set ℕ)} (hS : S.Countable)
    (hSd : ∀ A ∈ S, Tendsto (fun n ↦ d (w n)) (atTop ⊓ 𝓟 A) (𝓝 0))
    (hSi : ∀ A ∈ S, A.Infinite) :
    ∃ t : ℕ → ℝ, (∀ n, t n ∈ Icc (0 : ℝ) 1) ∧
      Tendsto (fun n ↦ t (n + 1) - t n) atTop (𝓝 0) ∧
      (∀ ε > 0, ∀ᶠ n in atTop, ε ≤ d (w n) → t n = G (w n)) ∧
      ∀ A ∈ S, (∃ᶠ n in atTop ⊓ 𝓟 A, t n = 0) ∧ (∃ᶠ n in atTop ⊓ 𝓟 A, t n = 1) := by
  classical
  set δ : ℕ → ℝ := fun n ↦ d (w n) with hδdef
  -- Kill points.
  obtain ⟨𝒜, h𝒜⟩ := (Set.countable_iff_exists_subset_range).mp hS
  let next : ℕ → ℕ → ℕ := fun m b ↦
    if h : ∃ n ∈ 𝒜 (Nat.unpair m).1, b ≤ n ∧ δ n ≤ 1 / (2 * ((m : ℝ) + 2)) then h.choose else b
  have next_ge (m b : ℕ) : b ≤ next m b := by
    simp only [next]
    split_ifs with h
    · exact h.choose_spec.2.1
    · exact le_rfl
  let q : Times :=
    { T := fun k ↦ Nat.rec 0 (fun m t ↦ next m (t + m + 1)) k
      zero := rfl
      gap := fun m ↦ next_ge m _ }
  have q_succ (m : ℕ) : q.T (m + 1) = next m (q.T m + m + 1) := rfl
  have q_kill (m : ℕ) (hA : 𝒜 (Nat.unpair m).1 ∈ S) :
      q.T (m + 1) ∈ 𝒜 (Nat.unpair m).1 ∧ δ (q.T (m + 1)) ≤ 1 / (2 * ((m : ℝ) + 2)) := by
    have hex : ∃ n ∈ 𝒜 (Nat.unpair m).1, q.T m + m + 1 ≤ n ∧
        δ n ≤ 1 / (2 * ((m : ℝ) + 2)) := by
      have hne : (atTop ⊓ 𝓟 (𝒜 (Nat.unpair m).1)).NeBot := by
        rw [← frequently_true_iff_neBot, (atTop_basis.inf_principal _).frequently_iff]
        intro B _
        obtain ⟨n, hn, hB⟩ := (hSi _ hA).exists_gt B
        exact ⟨n, ⟨hB.le, hn⟩, trivial⟩
      have hpos : (0 : ℝ) < 1 / (2 * ((m : ℝ) + 2)) := by positivity
      have h1 := (hSd _ hA).eventually (Iio_mem_nhds hpos)
      have h2 : ∀ᶠ n in atTop ⊓ 𝓟 (𝒜 (Nat.unpair m).1), n ∈ 𝒜 (Nat.unpair m).1 :=
        mem_inf_of_right (mem_principal_self _)
      have h3 : ∀ᶠ n in atTop ⊓ 𝓟 (𝒜 (Nat.unpair m).1), q.T m + m + 1 ≤ n :=
        mem_inf_of_left (eventually_ge_atTop _)
      obtain ⟨n, hn1, hn2, hn3⟩ := (h1.and (h2.and h3)).exists
      exact ⟨n, hn2, hn3, (show δ n < _ from hn1).le⟩
    rw [q_succ]
    simp only [next, hex, dite_true]
    exact ⟨hex.choose_spec.1, hex.choose_spec.2.2⟩
  let v : ℕ → ℝ := fun k ↦ if k = 0 then 0 else (((Nat.unpair (k - 1)).2 % 2 : ℕ) : ℝ)
  have hv (k : ℕ) : v k ∈ Icc (0 : ℝ) 1 := by
    simp only [v]
    split_ifs
    · exact ⟨le_rfl, zero_le_one⟩
    · have : (Nat.unpair (k - 1)).2 % 2 < 2 := Nat.mod_lt _ (by norm_num)
      have h : (((Nat.unpair (k - 1)).2 % 2 : ℕ) : ℝ) ≤ 1 := by
        exact_mod_cast (by omega : (Nat.unpair (k - 1)).2 % 2 ≤ 1)
      exact ⟨Nat.cast_nonneg _, h⟩
  let h : ℕ → ℝ := q.interp v
  -- Increments of `δ` and of `G ∘ w`.
  have hδ : Tendsto (fun n ↦ dist (δ n) (δ (n + 1))) atTop (𝓝 0) :=
    tendsto_uniformity_iff_dist_tendsto_zero.mp
      ((show Tendsto (fun x : α × α ↦ (d x.1, d x.2)) (𝓤 α) (𝓤 ℝ) from
        CompactSpace.uniformContinuous_of_continuous hd).comp hw)
  have hNδ (k : ℕ) : ∃ N, ∀ n ≥ N, |δ (n + 1) - δ n| ≤ 1 / ((k : ℝ) + 1) ^ 3 := by
    have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) ^ 3 := by positivity
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hδ.eventually (Iio_mem_nhds hpos))
    refine ⟨N, fun n hn ↦ ?_⟩
    have := hN n hn
    rw [Real.dist_eq, abs_sub_comm] at this
    exact this.le
  have hNG (k : ℕ) : ∃ N, ∀ n ≥ N, 1 / (2 * ((k : ℝ) + 1)) ≤ δ n →
      |G (w (n + 1)) - G (w n)| ≤ 1 / ((k : ℝ) + 1) := by
    have hs : IsCompact {x | 1 / (2 * ((k : ℝ) + 1)) ≤ d x} :=
      (isClosed_le continuous_const hd).isCompact
    have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
    have hU := hs.uniformContinuousAt_of_continuousAt G
      (fun x hx ↦ hG x (lt_of_lt_of_le (by positivity) hx)) (Metric.dist_mem_uniformity hpos)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hw hU)
    refine ⟨N, fun n hn hδn ↦ ?_⟩
    have := hN n hn hδn
    rw [Set.mem_ofPred_eq, Real.dist_eq, abs_sub_comm] at this
    exact this.le
  choose Nδ hNδ using hNδ
  choose NG hNG using hNG
  let N : ℕ → ℕ := fun k ↦ max (max (Nδ k) (NG k)) (q.T k + 1)
  let P : Times := Times.ofBound N
  let ψ : ℕ → ℝ := P.level
  have hPN {n : ℕ} (hn : 0 < P.phase n) : N (P.phase n) ≤ n :=
    (Times.ofBound_ge N hn).trans (P.T_phase_le n)
  have hψ0 (n : ℕ) : 0 ≤ ψ n := (Nat.cast_nonneg _).trans (P.phase_le_level n)
  -- The cut-off and the new coordinate.
  let lam : ℕ → ℝ := fun n ↦ clamp (2 * δ n * ψ n - 1)
  let t : ℕ → ℝ := fun n ↦ lam n * G (w n) + (1 - lam n) * h n
  have hlam (n : ℕ) : lam n ∈ Icc (0 : ℝ) 1 := clamp_mem _
  have hh (n : ℕ) : h n ∈ Icc (0 : ℝ) 1 := q.interp_mem v hv n
  refine ⟨t, fun n ↦ ?_, ?_, ?_, ?_⟩
  · obtain ⟨l0, l1⟩ := hlam n
    obtain ⟨g0, g1⟩ := hG01 (w n)
    obtain ⟨h0, h1⟩ := hh n
    constructor <;> simp only [t] <;> nlinarith
  · -- Slow variation.
    have hbound : ∀ᶠ n in atTop, |t (n + 1) - t n| ≤
        7 / ((P.phase n : ℝ) + 1) + 1 / ((q.phase n : ℝ) + 1) := by
      filter_upwards [P.tendsto_phase.eventually_ge_atTop 1] with n hn
      set k := P.phase n with hk
      have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have hNn := hPN (show 0 < P.phase n from hn)
      rw [← hk] at hNn
      have hδn : |δ (n + 1) - δ n| ≤ 1 / ((k : ℝ) + 1) ^ 3 :=
        hNδ k n ((le_max_left _ _).trans ((le_max_left _ _).trans hNn))
      exact incr_bound (show 1 ≤ k from hn) hδn (hd1 _) (hψ0 n) (P.level_lt n)
        (P.level_mono n) (P.level_succ_le n)
        (hNG k n ((le_max_right _ _).trans ((le_max_left _ _).trans hNn)))
        (hG01 _) (hh _) (q.abs_interp_succ_le v hv n)
    have hlim : Tendsto (fun n ↦ 7 / ((P.phase n : ℝ) + 1) + 1 / ((q.phase n : ℝ) + 1))
        atTop (𝓝 0) := by
      have a : Tendsto (fun n ↦ 7 / ((P.phase n : ℝ) + 1)) atTop (𝓝 0) := by
        have := ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
          P.tendsto_phase).const_mul 7
        rw [mul_zero] at this
        refine this.congr fun n ↦ ?_
        simp only [Function.comp_apply]
        ring
      have b := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp q.tendsto_phase
      simpa using a.add b
    exact (tendsto_zero_iff_abs_tendsto_zero _).mpr
      (squeeze_zero' (Eventually.of_forall fun n ↦ abs_nonneg _) hbound hlim)
  · -- Agreement with `G ∘ w` away from the zero set of `d`.
    intro ε hε
    filter_upwards [P.tendsto_level.eventually_ge_atTop (1 / ε)] with n hn hεn
    have hl : lam n = 1 := by
      apply clamp_of_one_le
      have : 1 ≤ δ n * ψ n := by
        calc (1 : ℝ) = ε * (1 / ε) := by field_simp
          _ ≤ δ n * ψ n := mul_le_mul hεn hn (by positivity) (hd1 _).1
      linarith
    simp only [t, hl, one_mul, sub_self, zero_mul, add_zero]
  · -- Oscillation along each kill set.
    intro A hA
    obtain ⟨j, rfl⟩ := h𝒜 hA
    have hkill (i : ℕ) : t (q.T (Nat.pair j i + 1)) = ((i % 2 : ℕ) : ℝ) := by
      set m := Nat.pair j i
      have hm : (Nat.unpair m).1 = j := by simp [m]
      have hA' : 𝒜 (Nat.unpair m).1 ∈ S := by rw [hm]; exact hA
      obtain ⟨-, hδm⟩ := q_kill m hA'
      have hphase : P.phase (q.T (m + 1)) ≤ m + 1 := by
        by_contra hc
        push Not at hc
        have h1 : P.T (m + 2) ≤ P.T (P.phase (q.T (m + 1))) := P.strictMono.monotone hc
        have h2 := P.T_phase_le (q.T (m + 1))
        have h3 : N (m + 2) ≤ P.T (m + 2) := Times.ofBound_ge N (by omega)
        have h4 : q.T (m + 2) + 1 ≤ N (m + 2) := le_max_right _ _
        have h5 := q.strictMono (show m + 1 < m + 2 by omega)
        omega
      have hψm : ψ (q.T (m + 1)) < m + 2 := by
        have := P.level_lt (q.T (m + 1))
        have : (P.phase (q.T (m + 1)) : ℝ) ≤ m + 1 := by exact_mod_cast hphase
        linarith
      have hl : lam (q.T (m + 1)) = 0 := by
        apply clamp_of_nonpos
        have hm2 : (0 : ℝ) < (m : ℝ) + 2 := by positivity
        have : δ (q.T (m + 1)) * ψ (q.T (m + 1)) ≤ 1 / 2 := by
          calc δ (q.T (m + 1)) * ψ (q.T (m + 1)) ≤ 1 / (2 * ((m : ℝ) + 2)) * ((m : ℝ) + 2) :=
                mul_le_mul hδm hψm.le (hψ0 _) (by positivity)
            _ = 1 / 2 := by field_simp
        linarith
      have hhv : h (q.T (m + 1)) = v (m + 1) := q.interp_T v (m + 1)
      simp only [t, hl, zero_mul, sub_zero, one_mul, zero_add, hhv, v]
      simp [m]
    have hmem (i : ℕ) : q.T (Nat.pair j i + 1) ∈ 𝒜 j := by
      have hm : (Nat.unpair (Nat.pair j i)).1 = j := by simp
      have hA' : 𝒜 (Nat.unpair (Nat.pair j i)).1 ∈ S := by rw [hm]; exact hA
      have := (q_kill (Nat.pair j i) hA').1
      rwa [hm] at this
    have hlarge (i : ℕ) : i ≤ q.T (Nat.pair j i + 1) :=
      (Nat.right_le_pair j i).trans ((Nat.le_succ _).trans (q.le_T _))
    constructor
    · refine frequently_of_forall fun B ↦ ⟨_, (by omega : B ≤ 2 * B).trans (hlarge (2 * B)),
        hmem _, ?_⟩
      rw [hkill]; simp
    · refine frequently_of_forall fun B ↦ ⟨_, (by omega : B ≤ 2 * B + 1).trans
        (hlarge (2 * B + 1)), hmem _, ?_⟩
      rw [hkill]; simp [Nat.add_mod]

end

end TopologyByExample.ConnectedEfimov
