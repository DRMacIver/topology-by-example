/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Order
public import MLC.Centers.Invariance
public import MLC.Centers.Landing
public import MLC.Centers.RayDynamics

@[expose] public section

/-! # Centers, Follow

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The ray and its landing point along the path (Section 10.2, first part) -/

/-- **PROVED** (`RayL.raysLand`; [Mil90, Theorem 18.10, Theorem 18.11 and Lemma 18.12]; Douady-Hubbard, Sullivan). For a connected Julia set, a periodic external ray lands
at a repelling or parabolic periodic point; and a ray that lands at a repelling or parabolic periodic point is periodic. -/
def RaysLand : Prop := ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ c : ℂ, Gr c 0 = 0 → ∀ ϑ : ℝ,
  (∀ m : ℕ, 0 < m → (∃ a : ℤ, 2 ^ m * ϑ - ϑ = a) → ∃ x, Lands Y c ϑ x ∧ (f c)^[m] x = x ∧
    (1 < ‖deriv (f c)^[m] x‖ ∨ ∃ q : ℕ, 0 < q ∧ deriv (f c)^[m] x ^ q = 1)) ∧
  ∀ (x : ℂ) (l : ℕ), 0 < l → (f c)^[l] x = x → (1 < ‖deriv (f c)^[l] x‖ ∨ ∃ q : ℕ, 0 < q ∧ deriv (f c)^[l] x ^ q = 1) → Lands Y c ϑ x →
    ∃ m : ℕ, 0 < m ∧ ∃ a : ℤ, 2 ^ m * ϑ - ϑ = a

/-- The dynamics at the root `ψ(1)` of a satellite component of period `n`, for the cycles and the rays. -/
structure RootRays (Y : ℂ → ℂ → ℂ) (c : ℂ) (n : ℕ) : Prop where
  /-- **ACCEPTED** ([Mil00b, 6.1 and its proof]; Fatou): every cycle other than the parabolic one repels; the parabolic cycle has period `n₋ ∣ n` -/
  cycles : ∀ (x : ℂ) (l : ℕ), 0 < l → (f c)^[l] x = x → 1 < ‖deriv (f c)^[l] x‖ ∨ (f c)^[n] x = x
  /-- **NEW** ([Jas26b, Section 10.2], from [Mil90, 7.2 and 7.10]; compare [Mil00b, Section 4]): "the rays that land on the parabolic cycle are fixed by `fⁿ`" -/
  rays : ∀ (ϑ : ℝ) (x : ℂ) (l : ℕ), 0 < l → (f c)^[l] x = x → Lands Y c ϑ x → (∃ q : ℕ, 0 < q ∧ deriv (f c)^[l] x ^ q = 1) →
    ∃ a : ℤ, 2 ^ n * ϑ - ϑ = a

section
variable {Y : ℂ → ℂ → ℂ} {c : ℂ}

lemma uc_add_int (ϑ : ℝ) (a : ℤ) : uc (ϑ + a) = uc ϑ := by
  rw [uc, uc, exp_eq_exp_iff_exists_int]; exact ⟨a, by push_cast; ring⟩

lemma ray_add_int (ϑ : ℝ) (a : ℤ) (d : ℝ) : ray Y c (ϑ + a) d = ray Y c ϑ d := by rw [ray, ray, wd, wd, uc_add_int]

lemma iter_ray (hY : Ext Y) (h0 : Gr c 0 = 0) (ϑ d : ℝ) (m : ℕ) : (f c)^[m] (ray Y c ϑ d) = ray Y c (2 ^ m * ϑ) (d - m) := by
  induction m with
  | zero => simp
  | succ m ih => rw [Function.iterate_succ_apply', ih, f_ray hY h0]; congr 1 <;> push_cast <;> ring

lemma iter_ray_per (hY : Ext Y) (h0 : Gr c 0 = 0) {ϑ : ℝ} {m : ℕ} (h : ∃ a : ℤ, 2 ^ m * ϑ - ϑ = a) (d : ℝ) :
    (f c)^[m] (ray Y c ϑ d) = ray Y c ϑ (d - m) := by
  obtain ⟨a, ha⟩ := h
  rw [iter_ray hY h0, show (2 : ℝ) ^ m * ϑ = ϑ + a by linarith, ray_add_int]

/-- a ray that is fixed by `f^m` lands at a fixed point of `f^m` -/
lemma lands_fix (hY : Ext Y) (h0 : Gr c 0 = 0) {ϑ : ℝ} {m : ℕ} (h : ∃ a : ℤ, 2 ^ m * ϑ - ϑ = a) {x : ℂ} (hx : Lands Y c ϑ x) : (f c)^[m] x = x := by
  have h1 := (((differentiable_f c).iterate m).continuous.tendsto x).comp hx
  have h2 : Tendsto (fun d : ℝ => d + m) atTop atTop := tendsto_atTop_add_const_right _ _ tendsto_id
  refine tendsto_nhds_unique (h1.comp h2) (hx.congr fun d => ?_)
  simp only [Function.comp]
  rw [iter_ray_per hY h0 h, add_sub_cancel_right]

end

/-- the multiplier of an iterate at a point of an attracting cycle -/
lemma att_mult {c z μ x : ℂ} {n l i : ℕ} (h : IsCycle c n z μ) (hμ : ‖μ‖ < 1) (hx : (f c)^[i] z = x) (hl : 0 < l) (hfix : (f c)^[l] x = x) :
    ‖deriv (f c)^[l] x‖ < 1 := by
  have hmem : x ∈ cyc c n z := hx ▸ h.mem i
  have hfn := h.fix_of_mem hmem
  obtain ⟨μ', hμ', h1⟩ : ∃ μ' : ℂ, ‖μ'‖ < 1 ∧ HasDerivAt (f c)^[n] μ' x := by
    by_cases h0 : μ = 0
    · refine ⟨0, by simp, ?_⟩
      have h2 := iter_deriv c x n
      have h3 : (0 : ℂ) ∈ cyc c n z := h.mult_eq_zero.1 h0
      -- `0` is on the orbit of `x`
      obtain ⟨j, hj⟩ := IsCycle.exists_of_mem h3
      obtain ⟨e, he⟩ : ∃ e : ℕ, (f c)^[e] x = 0 := by
        refine ⟨j + (n * i - i), ?_⟩
        have hin : i ≤ n * i := Nat.le_mul_of_pos_left _ h.pos
        rw [← hx, ← Function.iterate_add_apply, show j + (n * i - i) + i = j + n * i by omega, Function.iterate_add_apply, Function.iterate_mul]
        have : Function.IsFixedPt (f c)^[n] z := h.fix
        rw [(this.iterate i).eq, hj]
      have he' : (f c)^[e % n] x = 0 := by
        have h4 : (f c)^[e % n + n * (e / n)] x = 0 := by rwa [Nat.mod_add_div]
        rw [Function.iterate_add_apply, Function.iterate_mul] at h4
        have : Function.IsFixedPt (f c)^[n] x := hfn
        rwa [(this.iterate _).eq] at h4
      rwa [Finset.prod_eq_zero (Finset.mem_range.2 (Nat.mod_lt e h.pos)) (by rw [he', mul_zero])] at h2
    · exact ⟨μ, hμ, h.hasDerivAt h0 hmem⟩
  have h2 : HasDerivAt (f c)^[l] (deriv (f c)^[l] x) x := ((differentiable_f c).iterate l x).hasDerivAt
  have h3 := HasDerivAt.iterate x h1 hfn l
  have h4 := HasDerivAt.iterate x h2 hfix n
  rw [← Function.iterate_mul] at h3 h4
  rw [mul_comm l n] at h4
  have h5 := h3.unique h4
  by_contra! h6
  have h7 : 1 ≤ ‖deriv (f c)^[l] x ^ n‖ := by rw [norm_pow]; exact one_le_pow₀ h6
  have h8 : ‖μ' ^ l‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hμ' hl.ne'
  rw [h5] at h8; linarith

/-- `c(s)` lies in the Mandelbrot set also for `|μ| = 1` -/
lemma G_zero' {κ εF : ℝ} (hε : 0 < εF) (h41 : L41 κ εF) {ψ : ℂ → ℂ} {n : ℕ} (h : Comp κ ψ n) {μ : ℂ} (hμ : ‖μ‖ ≤ 1) : Gr (ψ μ) 0 = 0 := by
  refine le_antisymm (le_of_forall_pos_lt_add fun δ hδ => ?_) (Gr_nonneg _ _)
  obtain ⟨j, hj⟩ := exists_pow_lt_of_lt_one hδ (show (1 / 2 : ℝ) < 1 by norm_num)
  have h0 : 0 < εF / ((j + 2 : ℕ) : ℝ) ^ 2 := by positivity
  have h1 := (h41 ψ n h (j + 2) μ (by omega) (by linarith)).1
  have h2 : ((2 : ℝ) ^ ((j + 2) * n))⁻¹ ≤ (1 / 2) ^ j := by
    rw [one_div, inv_pow]
    refine inv_anti₀ (by positivity) (pow_le_pow_right₀ one_le_two ?_)
    have := h.n_pos; nlinarith
  linarith

section
variable {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {κ : ℝ}

lemma rs_mem' {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) : 0 ≤ rs s ∧ rs s ≤ 1 := by
  unfold rs
  have h1 : s ^ 2 ≤ 1 := by nlinarith [hs.1, hs.2]
  exact ⟨div_nonneg (by linarith) (by positivity), by rw [div_le_one (by positivity)]; nlinarith [sq_nonneg s]⟩

lemma rs_lt' {s : ℝ} (h0 : s ≠ 0) : rs s < 1 := by
  unfold rs; rw [div_lt_one (by positivity)]; have := sq_pos_of_ne_zero h0; linarith

/-- every parameter of the path is `ψ_{H⁻}(μ)` or `ψ_H(μ)` with `|μ| = r` -/
lemma cc_cases (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) : ∃ μ : ℂ, ‖μ‖ = rs s ∧ (cc ψp ψ ξ s = ψp μ ∨ cc ψp ψ ξ s = ψ μ) := by
  have hr := (rs_mem' hs).1
  unfold cc
  split_ifs
  · exact ⟨rs s * ξ, by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg hr], Or.inl rfl⟩
  · exact ⟨rs s, by rw [norm_real, Real.norm_of_nonneg hr], Or.inr rfl⟩

lemma cc_cont (hκ : 0 < κ) (hcp : Comp κ ψp nm) (hcs : Comp κ ψ (k * nm)) (hξ : ‖ξ‖ = 1) (h11 : ψ 1 = ψp ξ) :
    ContinuousOn (cc ψp ψ ξ) (Icc (-1) 1) := by
  have h1 : ContinuousOn (fun s : ℝ => ψp (rs s * ξ)) (Icc (-1) 1) := fun s hs => by
    refine ContinuousAt.continuousWithinAt (ContinuousAt.comp (g := ψp) (f := fun s : ℝ => (rs s : ℂ) * ξ) ?_ ?_)
    · refine (hcp.analytic ?_).continuousAt
      rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg (rs_mem' hs).1]; linarith [(rs_mem' hs).2]
    · exact ((continuous_ofReal.comp continuous_rs).mul continuous_const).continuousAt
  have h2 : ContinuousOn (fun s : ℝ => ψ (rs s)) (Icc (-1) 1) := fun s hs => by
    refine ContinuousAt.continuousWithinAt (ContinuousAt.comp (g := ψ) (f := fun s : ℝ => (rs s : ℂ)) ?_ ?_)
    · refine (hcs.analytic ?_).continuousAt
      rw [norm_real, Real.norm_of_nonneg (rs_mem' hs).1]; linarith [(rs_mem' hs).2]
    · exact (continuous_ofReal.comp continuous_rs).continuousAt
  unfold cc
  refine ContinuousOn.if (fun s hs => ?_) (h1.mono inter_subset_left) (h2.mono inter_subset_left)
  have h3 : frontier {s : ℝ | s ≤ 0} = {0} := frontier_Iic
  rw [h3] at hs
  rw [mem_singleton_iff.1 hs.2, rs_zero, ofReal_one, one_mul, h11]

lemma cc_G {εF : ℝ} (hε : 0 < εF) (h41 : L41 κ εF) (hcp : Comp κ ψp nm) (hcs : Comp κ ψ (k * nm)) (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) :
    Gr (cc ψp ψ ξ s) 0 = 0 := by
  obtain ⟨μ, h1, h2 | h2⟩ := cc_cases (ψp := ψp) (ψ := ψ) hξ hs <;> rw [h2]
  · exact G_zero' hε h41 hcp (by rw [h1]; exact (rs_mem' hs).2)
  · exact G_zero' hε h41 hcs (by rw [h1]; exact (rs_mem' hs).2)

/-- **Section 10.2, first part**: "The landing point stays repelling, also at the root. … The ray, with its landing point, depends continuously on `s`, and the
landing point keeps the exact period." Here `ϑ` is periodic under doubling, and not fixed by `2ⁿ`. -/
theorem rays_follow (hκ : 0 < κ) {εF : ℝ} (hε : 0 < εF) (h41 : L41 κ εF) (hcp : Comp κ ψp nm) (hcs : Comp κ ψ (k * nm)) (hξ : ‖ξ‖ = 1) (h11 : ψ 1 = ψp ξ)
    (hRL : RaysLand) {Y : ℂ → ℂ → ℂ} (hY : Ext Y) (hR : RootRays Y (ψ 1) (k * nm)) {ϑ : ℝ} {m : ℕ} (hm : 0 < m) (hϑ : ∃ a : ℤ, 2 ^ m * ϑ - ϑ = a)
    (hϑn : ¬ ∃ a : ℤ, 2 ^ (k * nm) * ϑ - ϑ = a) (h1 : ∀ x, Lands Y (cc ψp ψ ξ 1) ϑ x → (f (cc ψp ψ ξ 1))^[k * nm] x ≠ x) :
    ∃ x : ℝ → ℂ, (∀ s ∈ Icc (-1 : ℝ) 1, Lands Y (cc ψp ψ ξ s) ϑ (x s)) ∧ ContinuousOn x (Icc (-1) 1) ∧
      (∀ d : ℝ, ContinuousOn (fun p : ℝ × ℝ => rfun Y (cc ψp ψ ξ p.1) ϑ d (x p.1) p.2) (Icc (-1) 1 ×ˢ Icc 0 1)) ∧
      (∀ s ∈ Icc (-1 : ℝ) 1, (f (cc ψp ψ ξ s))^[m] (x s) = x s ∧ 1 < ‖deriv (f (cc ψp ψ ξ s))^[m] (x s)‖ ∧ (f (cc ψp ψ ξ s))^[k * nm] (x s) ≠ x s) := by
  have hG : ∀ s ∈ Icc (-1 : ℝ) 1, Gr (cc ψp ψ ξ s) 0 = 0 := fun s hs => cc_G hε h41 hcp hcs hξ hs
  have hcc := cc_cont hκ hcp hcs hξ h11
  -- the ray lands at a repelling point
  have hland : ∀ s : ℝ, ∃ x : ℂ, s ∈ Icc (-1 : ℝ) 1 → Lands Y (cc ψp ψ ξ s) ϑ x ∧ (f (cc ψp ψ ξ s))^[m] x = x ∧ 1 < ‖deriv (f (cc ψp ψ ξ s))^[m] x‖ := by
    intro s
    by_cases hs : s ∈ Icc (-1 : ℝ) 1
    swap; · exact ⟨0, fun h => absurd h hs⟩
    obtain ⟨x, h2, h3, h4⟩ := (hRL Y hY _ (hG s hs) ϑ).1 m hm hϑ
    refine ⟨x, fun _ => ⟨h2, h3, h4.resolve_right fun h5 => ?_⟩⟩
    rcases eq_or_ne s 0 with rfl | hs0
    · have hc0 : cc ψp ψ ξ 0 = ψ 1 := by rw [cc, ite_eq_left le_rfl, rs_zero, ofReal_one, one_mul, h11]
      rw [hc0] at h2 h3 h5
      exact hϑn (hR.rays ϑ x m hm h3 h2 h5)
    · have hr : rs s < 1 := rs_lt' hs0
      obtain ⟨q, hq, h6⟩ := h5
      have h7 : ‖deriv (f (cc ψp ψ ξ s))^[m] x‖ = 1 := by
        have : ‖deriv (f (cc ψp ψ ξ s))^[m] x‖ ^ q = 1 := by rw [← norm_pow, h6, norm_one]
        exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hq.ne').1 this
      obtain ⟨n', w, μ, hw, hμ⟩ : ∃ (n' : ℕ) (w μ : ℂ), IsCycle (cc ψp ψ ξ s) n' w μ ∧ ‖μ‖ < 1 := by
        obtain ⟨μ, h8, h9 | h9⟩ := cc_cases (ψp := ψp) (ψ := ψ) hξ hs
        · obtain ⟨w, hw⟩ := hcp.att μ (by rwa [h8]); exact ⟨_, w, μ, h9 ▸ hw, by rwa [h8]⟩
        · obtain ⟨w, hw⟩ := hcs.att μ (by rwa [h8]); exact ⟨_, w, μ, h9 ▸ hw, by rwa [h8]⟩
      have h8 : 1 < ‖deriv (f (cc ψp ψ ξ s))^[m] x‖ := AMap.repelling (c := cc ψp ψ ξ s) (w := w) (n := n') hw.pos hm hw.fix
        (by change ‖deriv (f (cc ψp ψ ξ s))^[n'] w‖ < 1; rwa [hw.mult]) h3 fun i hi => by
          have := att_mult hw hμ (i := i) hi hm h3
          linarith
      linarith
  choose x hx using hland
  have hr2 : ∀ p : ℝ × ℝ, p.1 ∈ Icc (-1 : ℝ) 1 → ContinuousWithinAt (fun p : ℝ × ℝ => ray Y (cc ψp ψ ξ p.1) ϑ p.2) (Icc (-1) 1 ×ˢ univ) p := fun p hp => by
    have h2 : ContinuousWithinAt (fun p : ℝ × ℝ => (wd ϑ p.2, cc ψp ψ ξ p.1)) (Icc (-1) 1 ×ˢ univ) p := by
      refine ContinuousWithinAt.prodMk ((continuous_wd ϑ).comp continuous_snd).continuousWithinAt ?_
      exact (hcc p.1 hp).comp continuousWithinAt_fst fun q hq => hq.1
    refine ContinuousWithinAt.comp (g := fun q : ℂ × ℂ => Y q.1 q.2) (f := fun p : ℝ × ℝ => (wd ϑ p.2, cc ψp ψ ξ p.1))
      (hY.cont _ ⟨one_lt_wd ϑ p.2, ?_⟩) h2 fun q hq => ⟨one_lt_wd ϑ q.2, ?_⟩
    · simp only [hG _ hp]; exact Real.log_pos (one_lt_wd ϑ _)
    · simp only [hG _ hq.1]; exact Real.log_pos (one_lt_wd ϑ _)
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  -- the tails of the ray
  have htail : ∀ s₀ ∈ Icc (-1 : ℝ) 1, ∀ ε > 0, ∃ δ > 0, ∃ T : ℝ, ∀ s ∈ Icc (-1 : ℝ) 1, |s - s₀| < δ → x s ∈ ball (x s₀) ε ∧
      ∀ d, T ≤ d → ray Y (cc ψp ψ ξ s) ϑ d ∈ ball (x s₀) ε := by
    intro s₀ hs₀ ε hε
    obtain ⟨h2, h3, h4⟩ := hx s₀ hs₀
    have hmt : Tendsto (fun τ : ℝ => (m : ℝ) * τ) atTop atTop := tendsto_id.const_mul_atTop hm0
    obtain ⟨δ, hδ, T, -, h5⟩ := tails hs₀ (hcc s₀ hs₀) h3 h4 (γ := fun s τ => ray Y (cc ψp ψ ξ s) ϑ (m * τ)) (T₀ := 0) (fun p hp => by
        refine ContinuousWithinAt.comp (g := fun p : ℝ × ℝ => ray Y (cc ψp ψ ξ p.1) ϑ p.2) (f := fun p : ℝ × ℝ => (p.1, m * p.2)) (hr2 _ hp.1)
          (by fun_prop) fun q hq => ⟨hq.1, mem_univ _⟩)
      (fun s hs τ _ => by rw [iter_ray_per hY (hG s hs) hϑ]; congr 1; ring) (h2.comp hmt) ε hε
    refine ⟨δ, hδ, m * T, fun s hs hsδ => ?_⟩
    obtain ⟨z, hz, -, h6, h7⟩ := h5 s hs hsδ
    have h8 : z = x s := tendsto_nhds_unique h6 ((hx s hs).1.comp hmt)
    refine ⟨h8 ▸ hz, fun d hd => ?_⟩
    have h9 := h7 (d / m) (by rw [le_div_iff₀ hm0]; linarith)
    rwa [mul_div_cancel₀ _ hm0.ne'] at h9
  have hxc : ContinuousOn x (Icc (-1) 1) := fun s₀ hs₀ => by
    rw [Metric.continuousWithinAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, _, h2⟩ := htail s₀ hs₀ ε hε
    exact ⟨δ, hδ, fun s hs h => (h2 s hs (by rwa [Real.dist_eq] at h)).1⟩
  refine ⟨x, fun s hs => (hx s hs).1, hxc, fun d => ?_, ?_⟩
  · -- joint continuity up to the landing point
    rintro ⟨s₀, t₀⟩ ⟨hs₀, ht₀⟩
    rcases (show (0 : ℝ) ≤ t₀ from ht₀.1).eq_or_lt with h0 | h0
    · subst h0
      rw [Metric.continuousWithinAt_iff]
      intro ε hε
      obtain ⟨δ, hδ, T, h2⟩ := htail s₀ hs₀ ε hε
      have h3 : 0 < 1 / (|T - d| + 1) := by positivity
      refine ⟨min δ (1 / (|T - d| + 1)), lt_min hδ h3, ?_⟩
      rintro ⟨s, t⟩ ⟨hs, ht⟩ hst
      rw [Prod.dist_eq, max_lt_iff] at hst
      simp only [Real.dist_eq, sub_zero] at hst
      obtain ⟨h4, h5⟩ := h2 s hs (hst.1.trans_le (min_le_left _ _))
      have e0 : rfun Y (cc ψp ψ ξ s₀) ϑ d (x s₀) 0 = x s₀ := by simp [rfun]
      simp only [e0]
      rw [rfun]; split_ifs with h6
      · exact h4
      · have h6 := not_le.1 h6
        refine h5 _ ?_
        have h7 : t < 1 / (|T - d| + 1) := by have := hst.2.trans_le (min_le_right _ _); rwa [abs_of_pos h6] at this
        have h8 : |T - d| + 1 < 1 / t := by rw [lt_div_iff₀ h6]; rw [lt_div_iff₀ (by positivity)] at h7; linarith
        have := le_abs_self (T - d)
        linarith
    · have h2 : ContinuousWithinAt (fun p : ℝ × ℝ => ray Y (cc ψp ψ ξ p.1) ϑ (d + (1 / p.2 - 1))) (Icc (-1) 1 ×ˢ Icc 0 1) (s₀, t₀) := by
        refine ContinuousWithinAt.comp (g := fun p : ℝ × ℝ => ray Y (cc ψp ψ ξ p.1) ϑ p.2) (f := fun p : ℝ × ℝ => (p.1, d + (1 / p.2 - 1))) (hr2 _ hs₀)
          ?_ fun q hq => ⟨hq.1, mem_univ _⟩
        refine ContinuousAt.continuousWithinAt (continuousAt_fst.prodMk ?_)
        exact continuousAt_const.add ((continuousAt_const.div continuousAt_snd h0.ne').sub continuousAt_const)
      refine h2.congr_of_eventuallyEq ?_ (by rw [rfun, ite_eq_right (not_le.2 h0)])
      have h3 : ∀ᶠ p : ℝ × ℝ in 𝓝 (s₀, t₀), 0 < p.2 := continuousAt_snd.eventually (lt_mem_nhds h0)
      filter_upwards [mem_nhdsWithin_of_mem_nhds h3] with p hp
      rw [rfun, ite_eq_right (not_le.2 hp)]
  · -- the exact period
    set A : Set ℝ := Icc (-1) 1
    have hpre : PreconnectedSpace A := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc
    set g : A → ℂ := fun s => (f (cc ψp ψ ξ s))^[k * nm] (x s) with hg
    have hxA : Continuous fun s : A => x s := continuousOn_iff_continuous_domRestrict.1 hxc
    have hcA : Continuous fun s : A => cc ψp ψ ξ s := continuousOn_iff_continuous_domRestrict.1 hcc
    have hgc : Continuous g := (continuous_iter (k * nm)).comp (hcA.prodMk hxA)
    have hcl : IsClopen {s : A | g s = x s} := by
      refine ⟨isClosed_eq hgc hxA, isOpen_iff_mem_nhds.2 fun s₀ h2 => ?_⟩
      obtain ⟨-, h3, h4⟩ := hx s₀ s₀.2
      obtain ⟨ρ, hρ, h5⟩ := repel_unique h3 h4
      filter_upwards [(Metric.tendsto_nhds.1 (hcA.tendsto s₀)) ρ hρ, (Metric.tendsto_nhds.1 (hxA.tendsto s₀)) ρ hρ,
        (Metric.tendsto_nhds.1 (hgc.tendsto s₀)) ρ hρ] with s h6 h7 h8
      have h9 : g s₀ = x s₀ := h2
      rw [h9] at h8
      refine h5 _ (by rwa [dist_eq_norm] at h6) _ h8 _ h7 ?_ (hx s s.2).2.1
      simp only [hg]
      rw [← Function.iterate_add_apply, add_comm, Function.iterate_add_apply, (hx s s.2).2.1]
    have h1m : (1 : ℝ) ∈ A := by constructor <;> norm_num
    intro s hs
    obtain ⟨-, h3, h4⟩ := hx s hs
    refine ⟨h3, h4, fun h5 => ?_⟩
    rcases isClopen_iff.1 hcl with h6 | h6
    · have : (⟨s, hs⟩ : A) ∈ ({s : A | g s = x s} : Set A) := h5
      rw [h6] at this; exact this
    · have : (⟨1, h1m⟩ : A) ∈ ({s : A | g s = x s} : Set A) := by rw [h6]; trivial
      exact h1 (x 1) (hx 1 h1m).1 this
end

end MLC.Centers
end
