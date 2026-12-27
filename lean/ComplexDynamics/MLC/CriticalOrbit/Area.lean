/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Domains

@[expose] public section

/-! # CriticalOrbit, Area

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal

namespace MLC.Crit
variable {𝒰 : Ultrafilter ℕ}

/-! ## 4. The area argument -/

lemma exists_ulim_mem {K : Set ℂ} (hK : IsCompact K) {x : ℕ → ℂ} (h : ∀ᶠ n in (𝒰 : Filter ℕ), x n ∈ K) :
    ∃ y ∈ K, Tendsto x 𝒰 (𝓝 y) :=
  hK.ultrafilter_le_nhds (𝒰.map x) (by rw [Ultrafilter.coe_map, le_principal_iff, mem_map]; exact h)

lemma cc_continuousOn {g : ℕ → ℂ → ℂ} {G : ℂ → ℂ} {S : Set ℂ} (h : ∀ z ∈ S, CC 𝒰 g z (G z)) : ContinuousOn G S := by
  intro z hz
  rw [ContinuousWithinAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ, hδ, h1⟩ := (h z hz).eventually (closedBall_mem_nhds (G z) (half_pos hε))
  filter_upwards [mem_nhdsWithin_of_mem_nhds (ball_mem_nhds z hδ), self_mem_nhdsWithin] with x hx hxS
  have : G x ∈ closedBall (G z) (ε / 2) :=
    isClosed_closedBall.mem_of_tendsto ((h x hxS).pt tendsto_const_nhds) (h1.mono fun m hm => hm x hx)
  rw [mem_closedBall] at this; linarith

/-- `u log (1/u)`, the reciprocal of the density of the punctured disk. -/
noncomputable def gg (u : ℝ) : ℝ := u * Real.log (1 / u)

lemma gg_pos {u : ℝ} (h0 : 0 < u) (h1 : u < 1) : 0 < gg u :=
  mul_pos h0 (Real.log_pos ((one_lt_div h0).2 h1))

lemma gg_cont {a₀ a₁ : ℝ} (h0 : 0 < a₀) : ContinuousOn gg (Icc a₀ a₁) := by
  unfold gg
  refine continuousOn_id.mul (ContinuousOn.log (continuousOn_const.div continuousOn_id fun x hx => ?_) fun x hx => ?_)
  · exact (h0.trans_le hx.1).ne'
  · exact (one_div_pos.2 (h0.trans_le hx.1)).ne'

lemma gg_near {a₀ a₁ : ℝ} (h0 : 0 < a₀) (h1 : a₁ < 1) : ∃ ε > 0, ∀ u v d : ℝ, a₀ ≤ u → u ≤ a₁ → |v - u| ≤ ε →
    1 - ε ≤ d → 0 < v ∧ v < 1 ∧ gg v ≤ 2 * d * gg u := by
  rcases le_or_gt a₀ a₁ with hle | hlt
  swap
  · exact ⟨1, one_pos, fun u v d h2 h3 => absurd (h2.trans h3) (not_le.2 hlt)⟩
  have hI : IsCompact (Icc (a₀ / 2) ((1 + a₁) / 2)) := isCompact_Icc
  have hc := gg_cont (a₀ := a₀ / 2) (a₁ := (1 + a₁) / 2) (by linarith)
  obtain ⟨w, hw, hmin⟩ := hI.exists_isMinOn ⟨a₀, by constructor <;> linarith⟩ hc
  have hm : 0 < gg w := gg_pos (by linarith [hw.1]) (by linarith [hw.2])
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.1 (hI.uniformContinuousOn_of_continuous hc) (gg w / 4) (by linarith)
  refine ⟨min (δ / 2) (min (1 / 4) (min (a₀ / 2) ((1 - a₁) / 2))), by
    refine lt_min (by linarith) (lt_min (by norm_num) (lt_min (by linarith) (by linarith))), fun u v d h2 h3 h4 h5 => ?_⟩
  have e1 := min_le_left (δ / 2) (min (1 / 4) (min (a₀ / 2) ((1 - a₁) / 2)))
  have e2 := (min_le_right (δ / 2) (min (1 / 4) (min (a₀ / 2) ((1 - a₁) / 2)))).trans (min_le_left _ _)
  have e3 := (min_le_right (δ / 2) (min (1 / 4) (min (a₀ / 2) ((1 - a₁) / 2)))).trans
    ((min_le_right _ _).trans (min_le_left _ _))
  have e4 := (min_le_right (δ / 2) (min (1 / 4) (min (a₀ / 2) ((1 - a₁) / 2)))).trans
    ((min_le_right _ _).trans (min_le_right _ _))
  have h6 := abs_le.1 h4
  have hvI : v ∈ Icc (a₀ / 2) ((1 + a₁) / 2) := ⟨by linarith, by linarith⟩
  have huI : u ∈ Icc (a₀ / 2) ((1 + a₁) / 2) := ⟨by linarith, by linarith⟩
  have h7 := hu v hvI u huI (by rw [Real.dist_eq]; linarith)
  rw [Real.dist_eq] at h7
  have h8 := (abs_lt.1 h7).2
  have h9 : gg w ≤ gg u := hmin huI
  refine ⟨by linarith [hvI.1], by linarith [hvI.2], ?_⟩
  have h10 : 3 / 4 ≤ d := by linarith
  nlinarith

/-- **Landau's estimate near an omitted value**, from Schottky's theorem. -/
lemma landau (hS : Near.Schottky) : ∃ C : ℝ, 0 < C ∧ ∀ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) →
    (∀ z ∈ ball (0 : ℂ) 1, g z ≠ 0 ∧ g z ≠ 1) → ‖g 0‖ ≤ 1 → ‖deriv g 0‖ ≤ C * √‖g 0‖ := by
  obtain ⟨S, hS⟩ := hS 1
  refine ⟨4 * √(|S| + 1), by positivity, fun g hg h01 h1 => ?_⟩
  obtain ⟨l₀, -, hl₀, hl₀'⟩ := Koebe.exists_log hg fun z hz => (h01 z hz).1
  have hg0 : g 0 ≠ 0 := (h01 0 (mem_ball_self one_pos)).1
  let l : ℂ → ℂ := fun z => l₀ z + log (g 0)
  have hl : DifferentiableOn ℂ l (ball 0 1) := fun z hz =>
    ((hl₀ z hz).add_const _).differentiableAt.differentiableWithinAt
  have hl' : ∀ z ∈ ball (0 : ℂ) 1, exp (l z) = g z := fun z hz => by
    simp only [l]; rw [exp_add, hl₀' z hz, exp_log hg0, div_mul_cancel₀ _ hg0]
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  let v : ℂ → ℂ := fun z => exp (l z / 2)
  have hv : ∀ z ∈ ball (0 : ℂ) 1, v z * v z = g z := fun z hz => by
    simp only [v]; rw [← exp_add, add_halves, hl' z hz]
  have hvd : DifferentiableOn ℂ v (ball 0 1) := (hl.div_const 2).cexp
  have hvn : ∀ z ∈ ball (0 : ℂ) 1, ‖v z‖ = √‖g z‖ := fun z hz => by
    rw [← hv z hz, norm_mul, Real.sqrt_mul_self (norm_nonneg _)]
  have h2 : ‖deriv v 0‖ ≤ √(|S| + 1) / (1 / 2) := by
    refine norm_deriv_le_of_forall_mem_sphere_norm_le (by norm_num)
      ((hvd.mono (closedBall_subset_ball (by norm_num))).diffContOnCl_ball subset_rfl) fun z hz => ?_
    rw [mem_sphere_zero_iff_norm] at hz
    rw [hvn z (by rw [mem_ball_zero_iff, hz]; norm_num)]
    exact Real.sqrt_le_sqrt ((hS g hg h01 h1 z hz.le).trans (by linarith [le_abs_self S]))
  have h3 : HasDerivAt v (deriv v 0) 0 := (hvd.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt
  have h4 : deriv g 0 = deriv v 0 * v 0 + v 0 * deriv v 0 := by
    refine ((h3.mul h3).congr_of_eventuallyEq ?_).deriv
    filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with z hz using (hv z hz).symm
  rw [h4, show deriv v 0 * v 0 + v 0 * deriv v 0 = 2 * (deriv v 0 * v 0) by ring, norm_mul, norm_mul, hvn 0 h0]
  have h5 : ‖(2 : ℂ)‖ = 2 := by simp
  rw [h5]
  have := Real.sqrt_nonneg ‖g 0‖
  rw [div_eq_mul_inv] at h2
  norm_num at h2
  nlinarith

section
variable {ξ : ℂ} {η : ℝ} {Cu cl : ℝ → ℝ} {p : ℕ → ℕ} {E : ℕ → Set ℂ} {b : ℕ → ℕ → ℂ}
  {Q : ℕ → ℂ → ℂ} {ψ : ℕ → ℕ → ℂ → ℂ} {lam : ℕ → ℂ → ℝ} {f : ℂ → ℂ} {K : Set ℂ}

lemma Seq.cover (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) (hK : IsCompact K) (hKs : K ⊆ f '' Dst) :
    ∃ a₀ a₁ : ℝ, 0 < a₀ ∧ a₁ < 1 ∧ ∀ᶠ n in (𝒰 : Filter ℕ), ∀ w ∈ K, ∃ t : ℂ, a₀ ≤ ‖t‖ ∧ ‖t‖ ≤ a₁ ∧ ψ n 0 t = w := by
  refine hK.induction_on (p := fun s => ∃ a₀ a₁ : ℝ, 0 < a₀ ∧ a₁ < 1 ∧ ∀ᶠ n in (𝒰 : Filter ℕ), ∀ w ∈ s,
    ∃ t : ℂ, a₀ ≤ ‖t‖ ∧ ‖t‖ ≤ a₁ ∧ ψ n 0 t = w) ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by simp⟩ ?_ ?_ fun z hz => ?_
  · rintro s t hst ⟨a₀, a₁, h0, h1, h⟩
    exact ⟨a₀, a₁, h0, h1, h.mono fun n hn w hw => hn w (hst hw)⟩
  · rintro s t ⟨a₀, a₁, h0, h1, h⟩ ⟨a₀', a₁', h0', h1', h'⟩
    refine ⟨min a₀ a₀', max a₁ a₁', lt_min h0 h0', max_lt h1 h1', (h.and h').mono fun n hn w hw => ?_⟩
    rcases hw with hw | hw
    · obtain ⟨t, h2, h3, h4⟩ := hn.1 w hw
      exact ⟨t, (min_le_left _ _).trans h2, h3.trans (le_max_left _ _), h4⟩
    · obtain ⟨t, h2, h3, h4⟩ := hn.2 w hw
      exact ⟨t, (min_le_right _ _).trans h2, h3.trans (le_max_right _ _), h4⟩
  · obtain ⟨t₀, ⟨ht, ht0⟩, rfl⟩ := hKs hz
    have h0 : 0 < ‖t₀‖ := norm_pos_iff.2 ht0
    have h1 := mem_ball_zero_iff.1 ht
    obtain ⟨δ, hδ, h⟩ := H.near L ht (r := min (‖t₀‖ / 2) ((1 - ‖t₀‖) / 2)) (lt_min (by linarith) (by linarith))
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ hδ), ‖t₀‖ / 2, (1 + ‖t₀‖) / 2, by linarith, by linarith,
      h.mono fun n hn w hw => ?_⟩
    obtain ⟨t, ⟨h2, -⟩, h3⟩ := hn w hw
    rw [mem_ball_iff_norm] at h2
    have h4 := norm_add_le (t - t₀) t₀
    rw [sub_add_cancel] at h4
    have h5 := norm_sub_le t (t - t₀)
    rw [sub_sub_cancel] at h5
    exact ⟨t, by linarith [min_le_left (‖t₀‖ / 2) ((1 - ‖t₀‖) / 2)],
      by linarith [min_le_right (‖t₀‖ / 2) ((1 - ‖t₀‖) / 2)], h3⟩

lemma rot_mem {ξ t : ℂ} (hξ : ‖ξ‖ = 1) (ht : t ∈ ball (0 : ℂ) 1) (m : ℕ) : ξ ^ m * t ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff] at ht ⊢; rwa [norm_mul, norm_pow, hξ, one_pow, one_mul]

lemma Seq.ret_iter (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1) (m : ℕ) :
    CC 𝒰 (fun n => ((Q n)^[p n])^[m]) (f t) (f (ξ ^ m * t)) := by
  have := CC.iter (𝒰 := 𝒰) (g := fun n => (Q n)^[p n]) (z := fun m => f (ξ ^ m * t)) (fun m => by
    have h := H.ret L (rot_mem H.xi_norm ht m)
    rwa [← mul_assoc, ← pow_succ'] at h) m
  simpa using this

/-- **Injectivity of the return** on compact subsets of `Ω`, by iterates close to the identity. -/
lemma Seq.inj (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) (hK : IsCompact K) (hKs : K ⊆ f '' Dst) :
    ∀ᶠ n in (𝒰 : Filter ℕ), InjOn (Q n)^[p n] K := by
  by_contra hcon
  rw [← Ultrafilter.eventually_not] at hcon
  have h1 : ∀ n, ∃ x y : ℂ, ¬ InjOn (Q n)^[p n] K → x ∈ K ∧ y ∈ K ∧ x ≠ y ∧ (Q n)^[p n] x = (Q n)^[p n] y := fun n => by
    by_cases h : InjOn (Q n)^[p n] K
    · exact ⟨0, 0, fun h' => absurd h h'⟩
    · have h' := h
      simp only [InjOn, not_forall] at h'
      obtain ⟨x, hx, y, hy, he, hne⟩ := h'
      exact ⟨x, y, fun _ => ⟨hx, hy, hne, he⟩⟩
  choose x y hxy using h1
  have h2 := hcon.mono fun n hn => hxy n hn
  obtain ⟨X, hX, hxX⟩ := exists_ulim_mem hK (h2.mono fun n hn => hn.1)
  obtain ⟨Y, hY, hyY⟩ := exists_ulim_mem hK (h2.mono fun n hn => hn.2.1)
  obtain ⟨s, ⟨hs, -⟩, rfl⟩ := hKs hX
  obtain ⟨t, ⟨ht, -⟩, rfl⟩ := hKs hY
  have hit' : ∀ m : ℕ, 0 < m → f (ξ ^ m * s) = f (ξ ^ m * t) := fun m hm => by
    refine tendsto_nhds_unique ((H.ret_iter L hs m).pt hxX) (((H.ret_iter L ht m).pt hyY).congr' ?_)
    refine h2.mono fun n hn => ?_
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
    simp only [Function.iterate_succ_apply, hn.2.2.2]
  have hs' := mem_ball_zero_iff.1 hs
  have ht' := mem_ball_zero_iff.1 ht
  -- a common compact disk
  set a := (1 + max ‖s‖ ‖t‖) / 2
  have hm1 : max ‖s‖ ‖t‖ < 1 := max_lt hs' ht'
  have ha1 : a < 1 := by simp only [a]; linarith
  have hsa : ‖s‖ < a := by simp only [a]; linarith [le_max_left ‖s‖ ‖t‖]
  have hta : ‖t‖ < a := by simp only [a]; linarith [le_max_right ‖s‖ ‖t‖]
  have ha0 : 0 < a := (norm_nonneg s).trans_lt hsa
  have hfu := (isCompact_closedBall (0 : ℂ) a).uniformContinuousOn_of_continuous
    (L.diff.continuousOn.mono (closedBall_subset_ball ha1))
  have hω : ∀ ε > 0, ∃ m : ℕ, 0 < m ∧ ∀ u : ℂ, ‖u‖ ≤ a → ‖f (ξ ^ m * u) - f u‖ < ε := fun ε hε => by
    obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.1 hfu ε hε
    obtain ⟨m, hm, hm'⟩ := Near.exists_pow_near H.xi_norm hδ
    refine ⟨m, hm, fun u hu' => ?_⟩
    rw [← dist_eq_norm_sub]
    refine hu _ ?_ _ (mem_closedBall_zero_iff.2 hu') ?_
    · rwa [mem_closedBall_zero_iff, norm_mul, norm_pow, H.xi_norm, one_pow, one_mul]
    · rw [dist_eq_norm_sub, show ξ ^ m * u - u = -((1 - ξ ^ m) * u) by ring, norm_neg, norm_mul]
      nlinarith [norm_nonneg (1 - ξ ^ m), norm_nonneg u]
  have hst : f s = f t := by
    by_contra hne
    have h3 := norm_pos_iff.2 (sub_ne_zero.2 hne)
    obtain ⟨m, hm, h4⟩ := hω (‖f s - f t‖ / 2) (by linarith)
    have h5 := h4 s hsa.le
    have h6 := h4 t hta.le
    rw [hit' m hm] at h5
    have h7 : f s - f t = (f (ξ ^ m * t) - f t) - (f (ξ ^ m * t) - f s) := by ring
    have h8 := norm_sub_le (f (ξ ^ m * t) - f t) (f (ξ ^ m * t) - f s)
    rw [← h7] at h8; linarith
  -- near the common limit an iterate is close to the identity
  obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 (image_open L.diff L.der (isOpen_ball (x := (0 : ℂ)) (ε := a))
    (ball_subset_ball ha1.le)) (f s) ⟨s, mem_ball_zero_iff.2 hsa, rfl⟩
  set r := δ / 2
  have hr : 0 < r := by simp only [r]; linarith
  obtain ⟨m, hm, h4⟩ := hω (r / 32) (by linarith)
  have h5 : ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ closedBall (f s) r, ‖((Q n)^[p n])^[m] z - z‖ ≤ r / 16 := by
    refine compact_eventually (isCompact_closedBall _ _) fun z hz => ?_
    obtain ⟨u, hu, rfl⟩ := hb (closedBall_subset_ball (by simp only [r]; linarith) hz)
    rw [mem_ball_zero_iff] at hu
    obtain ⟨δ', hδ', h6⟩ := (H.ret_iter L (mem_ball_zero_iff.2 (hu.trans ha1)) m).eventually
      (ball_mem_nhds _ (by linarith : (0 : ℝ) < r / 64))
    refine ⟨min δ' (r / 64), lt_min hδ' (by linarith), h6.mono fun n hn x hx => ?_⟩
    have h7 := mem_ball_iff_norm.1 (hn x (ball_subset_ball (min_le_left _ _) hx))
    have h8 := (mem_ball_iff_norm'.1 hx).trans_le (min_le_right _ _)
    have h9 := (h4 u hu.le).le
    calc ‖((Q n)^[p n])^[m] x - x‖ = ‖(((Q n)^[p n])^[m] x - f (ξ ^ m * u)) + (f (ξ ^ m * u) - f u) + (f u - x)‖ := by
          ring_nf
      _ ≤ _ := norm_add₃_le
      _ ≤ r / 16 := by linarith
  have hyY' : Tendsto y 𝒰 (𝓝 (f s)) := hst ▸ hyY
  obtain ⟨n, ⟨⟨-, -, hne, he⟩, h6⟩, h7, h8⟩ := ((h2.and h5).and ((hxX.eventually_mem (ball_mem_nhds _
    (by linarith : (0 : ℝ) < r / 8))).and (hyY'.eventually_mem (ball_mem_nhds _ (by linarith : (0 : ℝ) < r / 8))))).exists
  have h9 := Near.osc (g := fun z => ((Q n)^[p n])^[m] z - z) (a := y n) (ρ := r / 2) (C := r / 16) (z := x n)
    ((((H.Qd n).iterate _).iterate _).sub differentiable_id).differentiableOn (fun z hz => h6 z (by
      rw [mem_ball] at hz h8
      rw [mem_closedBall]; linarith [dist_triangle z (y n) (f s)])) (by
      rw [mem_ball] at h7 h8 ⊢
      linarith [dist_triangle_right (x n) (y n) (f s)])
  have h10 : ((Q n)^[p n])^[m] (x n) = ((Q n)^[p n])^[m] (y n) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
    simp only [Function.iterate_succ_apply, he]
  simp only [h10] at h9
  rw [sub_sub_sub_cancel_left, norm_sub_rev] at h9
  have h11 : 2 * (r / 16) / (r / 2) = 1 / 4 := by field_simp; norm_num
  rw [h11] at h9
  have := norm_pos_iff.2 (sub_ne_zero.2 hne)
  linarith

/-- **Disjointness of the images** `P^m (K)`, `0 ≤ m < p`. -/
lemma Seq.disj (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) (hK : IsCompact K) (hKs : K ⊆ f '' Dst) :
    ∀ᶠ n in (𝒰 : Filter ℕ), ∀ m l : ℕ, m < l → l < p n → ∀ x ∈ K, ∀ y ∈ K, (Q n)^[m] x ≠ (Q n)^[l] y := by
  by_contra hcon
  rw [← Ultrafilter.eventually_not] at hcon
  have h1 : ∀ n, ∃ (m l : ℕ) (x y : ℂ), (¬ ∀ m l : ℕ, m < l → l < p n → ∀ x ∈ K, ∀ y ∈ K, (Q n)^[m] x ≠ (Q n)^[l] y) →
      m < l ∧ l < p n ∧ x ∈ K ∧ y ∈ K ∧ (Q n)^[m] x = (Q n)^[l] y := fun n => by
    by_cases h : ∀ m l : ℕ, m < l → l < p n → ∀ x ∈ K, ∀ y ∈ K, (Q n)^[m] x ≠ (Q n)^[l] y
    · exact ⟨0, 0, 0, 0, fun h' => absurd h h'⟩
    · have h' := h
      push Not at h'
      obtain ⟨m, l, h1, h2, x, hx, y, hy, he⟩ := h'
      exact ⟨m, l, x, y, fun _ => ⟨h1, h2, hx, hy, he⟩⟩
  choose m l x y hxy using h1
  have h2 := hcon.mono fun n hn => hxy n hn
  obtain ⟨X, hX, hxX⟩ := exists_ulim_mem hK (h2.mono fun n hn => hn.2.2.1)
  obtain ⟨s, ⟨hs, hs0⟩, rfl⟩ := hKs hX
  obtain ⟨a₀, a₁, h0, h1, hcov⟩ := H.cover L hK hKs
  set ε := min (a₀ / 4) ((1 - a₁) / 4)
  have hε : 0 < ε := lt_min (by linarith) (by linarith)
  have hε1 : ε ≤ a₀ / 4 := min_le_left _ _
  have hε2 : ε ≤ (1 - a₁) / 4 := min_le_right _ _
  have h3 : ∀ᶠ n in (𝒰 : Filter ℕ), ∃ w : ℂ, w ∈ closedBall (0 : ℂ) ((1 + a₁) / 2) \ ball 0 (a₀ / 2) ∧
      ψ n (l n - m n) w = (Q n)^[p n] (x n) := by
    filter_upwards [h2, hcov, H.rot ((1 + a₁) / 2) (by linarith) ε hε] with n hn hn1 hn2
    obtain ⟨h4, h5, h6, h7, h8⟩ := hn
    obtain ⟨t, h9, h10, h11⟩ := hn1 _ h7
    obtain ⟨Φ, ζ, -, hζ, -, h12⟩ := hn2 (p n) le_rfl
    obtain ⟨Φ', ζ', -, hζ', -, h13⟩ := hn2 (l n - m n) (by omega)
    have h14 := h12 t (mem_ball_zero_iff.2 (by linarith))
    have key : ∀ (A B z : ℂ), ‖z‖ = 1 → ‖A - z * B‖ ≤ ε → ‖A‖ ≤ ‖B‖ + ε ∧ ‖B‖ - ε ≤ ‖A‖ := fun A B z hz h => by
      have e1 := norm_add_le (A - z * B) (z * B)
      have e2 := norm_sub_le A (A - z * B)
      rw [sub_add_cancel, norm_mul, hz, one_mul] at e1
      rw [sub_sub_cancel, norm_mul, hz, one_mul] at e2
      constructor <;> linarith
    have h15 := key _ _ _ hζ h14.2.2.2.1
    have h16 := h13 (Φ t) (mem_ball_zero_iff.2 (by linarith))
    have h17 := key _ _ _ hζ' h16.2.2.2.1
    refine ⟨Φ' (Φ t), ⟨mem_closedBall_zero_iff.2 (by linarith), fun h => ?_⟩, ?_⟩
    · rw [mem_ball_zero_iff] at h; linarith
    · rw [← h16.2.2.1, ← H.psi_per, ← h14.2.2.1, h11, ← Function.iterate_add_apply]
      have e1 : l n - m n + p n = (p n - m n) + l n := by omega
      rw [e1, Function.iterate_add_apply, ← h8, ← Function.iterate_add_apply, Nat.sub_add_cancel (by omega)]
  have h4 : ∀ n, ∃ w : ℂ, (∃ w : ℂ, w ∈ closedBall (0 : ℂ) ((1 + a₁) / 2) \ ball 0 (a₀ / 2) ∧
      ψ n (l n - m n) w = (Q n)^[p n] (x n)) → w ∈ closedBall (0 : ℂ) ((1 + a₁) / 2) \ ball 0 (a₀ / 2) ∧
      ψ n (l n - m n) w = (Q n)^[p n] (x n) := fun n => by
    by_cases h : ∃ w : ℂ, w ∈ closedBall (0 : ℂ) ((1 + a₁) / 2) \ ball 0 (a₀ / 2) ∧
      ψ n (l n - m n) w = (Q n)^[p n] (x n)
    · obtain ⟨w, hw⟩ := h; exact ⟨w, fun _ => hw⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose w hw using h4
  have h5 := h3.mono fun n hn => hw n hn
  obtain ⟨W, hW, hwW⟩ := exists_ulim_mem ((isCompact_closedBall (0 : ℂ) ((1 + a₁) / 2)).diff
    (isOpen_ball (x := (0 : ℂ)) (ε := a₀ / 2))) (h5.mono fun n hn => hn.1)
  have hW1 := mem_closedBall_zero_iff.1 hW.1
  refine H.no_other L (i := fun n => l n - m n) (w := w) (s := W) (y := f (ξ * s)) (h2.mono fun n hn => ?_) ⟨mem_ball_zero_iff.2 (by linarith), ?_⟩ hwW
    (((H.ret L hs).pt hxX).congr' (h5.mono fun n hn => hn.2.symm)) ⟨ξ * s, ⟨?_, ?_⟩, rfl⟩
  · constructor <;> omega
  · rintro rfl; exact hW.2 (mem_ball_self (by linarith))
  · simpa using rot_mem H.xi_norm hs 1
  · exact mul_ne_zero (norm_pos_iff.1 (by rw [H.xi_norm]; exact one_pos)) hs0

/-- **The partial iterates are almost isometries** on compact subsets of `Ω`; a factor `2` is enough. -/
lemma Seq.isom (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) (hK : IsCompact K) (hKs : K ⊆ f '' Dst) :
    ∀ᶠ n in (𝒰 : Filter ℕ), ∀ m ≤ p n, ∀ z ∈ K, (Q n)^[m] z ∉ E n ∧ 0 < lam n z ∧
      lam n z / 2 ≤ lam n ((Q n)^[m] z) * ‖deriv ((Q n)^[m]) z‖ := by
  obtain ⟨a₀, a₁, h0, h1, hcov⟩ := H.cover L hK hKs
  obtain ⟨ε, hε, hg⟩ := gg_near h0 h1
  filter_upwards [hcov, H.rot ((1 + a₁) / 2) (by linarith) ε hε] with n hn1 hn2 m hm z hz
  obtain ⟨t, h2, h3, rfl⟩ := hn1 z hz
  obtain ⟨Φ, ζ, hΦ, hζ, -, h4⟩ := hn2 m hm
  have hta : t ∈ ball (0 : ℂ) ((1 + a₁) / 2) := mem_ball_zero_iff.2 (by linarith)
  have ht1 : t ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 (by linarith)
  have ht0 : t ≠ 0 := norm_pos_iff.1 (by linarith)
  obtain ⟨h5, h6, h7, h8, h9⟩ := h4 t hta
  have h6 := h6 ht0
  have hΦ1 : Φ t ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 h5
  have e1 := norm_add_le (Φ t - ζ * t) (ζ * t)
  have e2 := norm_sub_le (Φ t) (Φ t - ζ * t)
  rw [sub_add_cancel, norm_mul, hζ, one_mul] at e1
  rw [sub_sub_cancel, norm_mul, hζ, one_mul] at e2
  have e3 := norm_sub_le (deriv Φ t) (deriv Φ t - ζ)
  rw [sub_sub_cancel, hζ] at e3
  obtain ⟨-, -, h10⟩ := hg ‖t‖ ‖Φ t‖ ‖deriv Φ t‖ h2 h3 (abs_le.2 ⟨by linarith, by linarith⟩) (by linarith)
  have hm1 := (H.chart n 0).metric t ht1 ht0
  have hm2 := (H.chart n m).metric (Φ t) hΦ1 h6
  -- chain rule
  have d1 : HasDerivAt (ψ n 0) (deriv (ψ n 0) t) t :=
    ((H.chart n 0).diff.differentiableAt (isOpen_ball.mem_nhds ht1)).hasDerivAt
  have d2 : HasDerivAt (ψ n m) (deriv (ψ n m) (Φ t)) (Φ t) :=
    ((H.chart n m).diff.differentiableAt (isOpen_ball.mem_nhds hΦ1)).hasDerivAt
  have d3 : HasDerivAt Φ (deriv Φ t) t := (hΦ.differentiableAt (isOpen_ball.mem_nhds hta)).hasDerivAt
  have d4 : HasDerivAt (Q n)^[m] (deriv ((Q n)^[m]) (ψ n 0 t)) (ψ n 0 t) :=
    ((H.Qd n).iterate m).differentiableAt.hasDerivAt
  have d5 := (d4.comp t d1).unique ((d2.comp t d3).congr_of_eventuallyEq (by
    filter_upwards [isOpen_ball.mem_nhds hta] with u hu using (h4 u hu).2.2.1))
  have d6 := congrArg norm d5
  rw [norm_mul, norm_mul] at d6
  change lam n (ψ n 0 t) * (gg ‖t‖ * ‖deriv (ψ n 0) t‖) = 1 at hm1
  change lam n (ψ n m (Φ t)) * (gg ‖Φ t‖ * ‖deriv (ψ n m) (Φ t)‖) = 1 at hm2
  have g1 : 0 < gg ‖t‖ := gg_pos (by linarith) (by linarith)
  have g2 : 0 < gg ‖Φ t‖ := gg_pos (norm_pos_iff.2 h6) h5
  have g3 : 0 < ‖deriv (ψ n 0) t‖ := (norm_nonneg _).lt_of_ne' fun h => by rw [h] at hm1; simp at hm1
  have hl : 0 < lam n (ψ n 0 t) := by
    by_contra hle
    push Not at hle
    nlinarith [mul_pos g1 g3]
  rw [h7]
  refine ⟨(H.chart n m).avoid _ hΦ1 h6, hl, ?_⟩
  set A := lam n (ψ n 0 t)
  set B := lam n (ψ n m (Φ t))
  set D := ‖deriv ((Q n)^[m]) (ψ n 0 t)‖
  have key : B * D * (gg ‖Φ t‖ * ‖deriv (ψ n 0) t‖) = ‖deriv Φ t‖ := by
    calc B * D * (gg ‖Φ t‖ * ‖deriv (ψ n 0) t‖) = B * gg ‖Φ t‖ * (D * ‖deriv (ψ n 0) t‖) := by ring
      _ = (B * (gg ‖Φ t‖ * ‖deriv (ψ n m) (Φ t)‖)) * ‖deriv Φ t‖ := by rw [d6]; ring
      _ = _ := by rw [hm2, one_mul]
  have h11 : A / 2 * (gg ‖Φ t‖ * ‖deriv (ψ n 0) t‖) ≤ B * D * (gg ‖Φ t‖ * ‖deriv (ψ n 0) t‖) := by
    rw [key]
    calc A / 2 * (gg ‖Φ t‖ * ‖deriv (ψ n 0) t‖) ≤ A / 2 * (2 * ‖deriv Φ t‖ * gg ‖t‖ * ‖deriv (ψ n 0) t‖) := by gcongr
      _ = (A * (gg ‖t‖ * ‖deriv (ψ n 0) t‖)) * ‖deriv Φ t‖ := by ring
      _ = _ := by rw [hm1, one_mul]
  exact le_of_mul_le_mul_right h11 (mul_pos g2 g3)

/-- **The area bound (4.3)**, up to a constant factor. -/
lemma Seq.area_le (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) (hK : IsCompact K) (hKs : K ⊆ f '' Dst) :
    ∀ᶠ n in (𝒰 : Filter ℕ), ∫⁻ z in K, ENNReal.ofReal (lam n z ^ 2 / 4) ≤ ENNReal.ofReal (4 * π) := by
  filter_upwards [H.inj L hK hKs, H.disj L hK hKs, H.isom L hK hKs] with n h1 h2 h3
  have hp := H.p_pos n
  have hinj : ∀ m < p n, InjOn (Q n)^[m] K := fun m hm x hx y hy he => h1 hx hy (by
    have : p n = (p n - m) + m := by omega
    rw [this, Function.iterate_add_apply, he, ← Function.iterate_add_apply])
  have hmeas : ∀ m, MeasurableSet ((Q n)^[m] '' K) := fun m =>
    (hK.image ((H.Qd n).iterate m).continuous).measurableSet
  have hone : ∀ m ∈ Finset.range (p n), ∫⁻ z in K, ENNReal.ofReal (lam n z ^ 2 / 4) ≤
      ∫⁻ z in (Q n)^[m] '' K, ENNReal.ofReal (lam n z ^ 2) := fun m hm => by
    rw [Finset.mem_range] at hm
    rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hK.measurableSet
      (f' := fun s => (ContinuousLinearMap.toSpanSingleton ℂ (deriv ((Q n)^[m]) s)).restrictScalars ℝ)
      (fun s _ => (((H.Qd n).iterate m).differentiableAt.hasDerivAt.hasFDerivAt.restrictScalars ℝ).hasFDerivWithinAt)
      (hinj m hm)]
    refine setLIntegral_mono' hK.measurableSet fun z hz => ?_
    obtain ⟨-, h4, h5⟩ := h3 m hm.le z hz
    rw [Cyl.abs_det_smulRight, ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have : (lam n z / 2) ^ 2 ≤ (lam n ((Q n)^[m] z) * ‖deriv ((Q n)^[m]) z‖) ^ 2 := by gcongr
    nlinarith
  have hsum := Finset.sum_le_sum hone
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← lintegral_biUnion_finset (fun m hm l hl hne => by
    rw [Function.onFun, Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    simp only [Finset.coe_range, mem_Iio] at hm hl
    rcases lt_or_gt_of_ne hne with h | h
    · exact h2 m l h hl x hx y hy he.symm
    · exact h2 l m h hm y hy x hx he) (fun m _ => hmeas m)] at hsum
  have h4 : ∫⁻ z in ⋃ m ∈ Finset.range (p n), (Q n)^[m] '' K, ENNReal.ofReal (lam n z ^ 2) ≤
      ENNReal.ofReal (4 * π * p n) := by
    refine (lintegral_mono_set ?_).trans (H.area n)
    refine iUnion₂_subset fun m hm => ?_
    rintro _ ⟨z, hz, rfl⟩
    exact (h3 m (Finset.mem_range.1 hm).le z hz).1
  have h5 := hsum.trans h4
  rw [mul_comm (4 * π) _, ENNReal.ofReal_mul (Nat.cast_nonneg _), ENNReal.ofReal_natCast] at h5
  exact (ENNReal.mul_le_mul_iff_right (by exact_mod_cast hp.ne') (ENNReal.natCast_ne_top _)).1 h5

end
end MLC.Crit

end
