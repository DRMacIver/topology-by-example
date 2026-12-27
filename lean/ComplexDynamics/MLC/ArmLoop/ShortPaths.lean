/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Winding

@[expose] public section

/-! # ArmLoop, Short Paths

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartD

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section Short

/-! ## 5. Short paths between points of `Σ_h` do not wind -/

/-- `Σ₀` in the internal coordinate: the circle `|b| = 1/2` and the part `1/2 ≤ b ≤ 1` of the arm. -/
def S₀ : Set ℂ := {b | ‖b‖ = 1 / 2 ∨ ∃ t ∈ Icc (1 / 2 : ℝ) 1, b = t}

lemma S₀_norm {b : ℂ} (hb : b ∈ S₀) : 1 / 2 ≤ ‖b‖ ∧ ‖b‖ ≤ 1 := by
  rcases hb with h | ⟨t, ht, rfl⟩
  · rw [h]; norm_num
  · rw [norm_real, Real.norm_of_nonneg (by linarith [ht.1])]; exact ht

lemma isCompact_S₀ : IsCompact S₀ := by
  have : S₀ = sphere (0 : ℂ) (1 / 2) ∪ (fun t : ℝ => (t : ℂ)) '' Icc (1 / 2) 1 := by
    ext b; simp only [S₀, mem_ofPred_eq, mem_union, mem_sphere_zero_iff_norm, mem_image]
    refine or_congr Iff.rfl ⟨fun ⟨t, h, e⟩ => ⟨t, h, e.symm⟩, fun ⟨t, h, e⟩ => ⟨t, h, e.symm⟩⟩
  rw [this]; exact (isCompact_sphere _ _).union (isCompact_Icc.image continuous_ofReal)

/-- `Σ_h` in the internal coordinate, `M = 2^h`: the circle `|b| = (1/2)^{1/M}` and the `M` spokes. -/
def Sh (M : ℕ) : Set ℂ := {b | b ^ M ∈ S₀}

lemma Sh_norm {M : ℕ} (hM : 0 < M) {b : ℂ} (hb : b ∈ Sh M) : ‖b‖ ≤ 1 ∧ b ≠ 0 := by
  have h := S₀_norm hb
  rw [norm_pow] at h
  refine ⟨(pow_le_one_iff_of_nonneg (norm_nonneg _) hM.ne').1 h.2, fun h0 => ?_⟩
  rw [h0, norm_zero, zero_pow hM.ne'] at h; linarith [h.1]

lemma isCompact_Sh {M : ℕ} (hM : 0 < M) : IsCompact (Sh M) :=
  (isCompact_closedBall (0 : ℂ) 1).of_isClosed_subset (isCompact_S₀.isClosed.preimage (continuous_pow M))
    fun _ hb => mem_closedBall_zero_iff.2 (Sh_norm hM hb).1

/-- points of the radii to the points of `Σ_h` -/
lemma radius_Sh {M : ℕ} {c : ℂ} (hc : c ∈ Sh M) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) :
    (x : ℂ) * c ∈ Sh M ∨ ‖(x : ℂ) * c‖ ^ M < 1 / 2 := by
  have h1 := pow_le_one₀ (n := M) hx.1 hx.2
  have h2 := pow_nonneg hx.1 M
  have h3 : ((x : ℂ) * c) ^ M = ((x ^ M : ℝ) : ℂ) * c ^ M := by rw [mul_pow, ofReal_pow]
  have h4 : ‖(x : ℂ) * c‖ ^ M = x ^ M * ‖c ^ M‖ := by rw [← norm_pow, h3, norm_mul, norm_real, Real.norm_of_nonneg h2]
  rcases hc with h | ⟨t, ht, h⟩
  · rcases eq_or_lt_of_le h1 with h5 | h5
    · left; left; rw [h3, h5]; simp [h]
    · right; rw [h4, h]; linarith
  · rw [h] at h3 h4
    rcases le_or_gt (1 / 2) (x ^ M * t) with h5 | h5
    · left; right; exact ⟨x ^ M * t, ⟨h5, by nlinarith [ht.1, ht.2]⟩, by rw [h3]; push_cast; ring⟩
    · right; rw [h4, norm_real, Real.norm_of_nonneg (by linarith [ht.1])]; exact h5

/-- The closing path from `b'` to `b`, along a radius or along two radii. -/
lemma exists_closing {b b' : ℂ} (hb : b ≠ 0) (hb' : b' ≠ 0) (hne : b ≠ b') : ∃ κ : ℝ → ℂ, Continuous κ ∧ κ 0 = b' ∧ κ 1 = b ∧
    InjOn κ (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∃ x ∈ Icc (0 : ℝ) 1, κ t = x * b ∨ κ t = x * b' := by
  by_cases h : ∃ x : ℝ, 0 < x ∧ b' = x * b
  · obtain ⟨x, hx, rfl⟩ := h
    have hx1 : x ≠ 1 := fun h => hne (by simp [h])
    refine ⟨fun t => (((1 - t) * x + t : ℝ) : ℂ) * b, by fun_prop, by simp, by simp, fun s hs t ht hst => ?_, fun t ht => ?_⟩
    · have h1 := mul_right_cancel₀ hb hst
      have h2 : (1 - s) * x + s = (1 - t) * x + t := by exact_mod_cast h1
      have h3 : (s - t) * (1 - x) = 0 := by linarith
      rcases mul_eq_zero.1 h3 with h4 | h4
      · linarith
      · exact absurd (by linarith) hx1
    · have h1 : 0 ≤ (1 - t) * x := mul_nonneg (by linarith [ht.2]) hx.le
      rcases le_or_gt x 1 with h2 | h2
      · exact ⟨(1 - t) * x + t, ⟨by linarith [ht.1], by nlinarith [ht.1, ht.2]⟩, Or.inl rfl⟩
      · refine ⟨(1 - t) + t / x, ⟨by have := div_nonneg ht.1 hx.le; linarith [ht.2], ?_⟩, Or.inr ?_⟩
        · have : t / x ≤ t := div_le_self ht.1 h2.le
          linarith
        · have : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
          push_cast; field_simp
  · push Not at h
    refine ⟨fun t => ((max (1 - 2 * t) 0 : ℝ) : ℂ) * b' + ((max (2 * t - 1) 0 : ℝ) : ℂ) * b, by fun_prop, ?_, ?_, ?_, fun t ht => ?_⟩
    · norm_num
    · norm_num
    · have key : ∀ s t : ℝ, s ≤ t → ((max (1 - 2 * s) 0 : ℝ) : ℂ) * b' + ((max (2 * s - 1) 0 : ℝ) : ℂ) * b =
          ((max (1 - 2 * t) 0 : ℝ) : ℂ) * b' + ((max (2 * t - 1) 0 : ℝ) : ℂ) * b → s = t := fun s t hst he => by
        rcases le_or_gt t (1 / 2) with h1 | h1
        · rw [max_eq_left (by linarith), max_eq_right (by linarith), max_eq_left (by linarith), max_eq_right (by linarith)] at he
          simpa [hb'] using he
        · rw [max_eq_right (by linarith : 1 - 2 * t ≤ 0), max_eq_left (by linarith : 0 ≤ 2 * t - 1)] at he
          rcases le_or_gt (1 / 2) s with h3 | h3
          · rw [max_eq_right (by linarith), max_eq_left (by linarith)] at he
            simpa [hb] using he
          · rw [max_eq_left (by linarith), max_eq_right (by linarith)] at he
            exfalso
            refine h ((2 * t - 1) / (1 - 2 * s)) (div_pos (by linarith) (by linarith)) ?_
            have h4 : ((1 - 2 * s : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (by linarith : (1 - 2 * s : ℝ) ≠ 0)
            rw [ofReal_div, div_mul_eq_mul_div, eq_div_iff h4]
            simp only [ofReal_zero, zero_mul, add_zero, zero_add] at he
            rw [mul_comm]; exact he
      intro s _ t _ he
      rcases le_total s t with h' | h'
      · exact key s t h' he
      · exact (key t s h' he.symm).symm
    · rcases le_or_gt t (1 / 2) with h1 | h1
      · exact ⟨1 - 2 * t, ⟨by linarith, by linarith [ht.1]⟩, Or.inr (by
          show _ + _ = _
          rw [max_eq_left (by linarith), max_eq_right (by linarith)]; simp)⟩
      · exact ⟨2 * t - 1, ⟨by linarith, by linarith [ht.2]⟩, Or.inl (by
          show _ + _ = _
          rw [max_eq_right (by linarith), max_eq_left (by linarith)]; simp)⟩

/-- What the winding argument uses: `q = F^h`, `M = 2^h`, `X = ℂ \ W`, `Y = q⁻¹ X`, `g` the inverse of the internal coordinate of `D₁`,
`w = w_i` with `i ≠ 1`. -/
structure WindData (X Y : Set ℂ) (q : Polynomial ℂ) (g : ℂ → ℂ) (M : ℕ) (w : ℂ) : Prop where
  open_Y : IsOpen Y
  conn_Y : IsPreconnected Y
  univ : ∀ P : ℂ → ℂ, Univ Y P → Univ X fun z => q.eval (P z)
  M_pos : 0 < M
  gc : ContinuousOn g (closedBall 0 1)
  gi : InjOn g (closedBall 0 1)
  gd : DifferentiableOn ℂ g (ball 0 1)
  gq : ∀ b : ℂ, ‖b‖ ≤ 1 → q.eval (g b) = g (b ^ M)
  gw : ∀ b : ℂ, ‖b‖ ≤ 1 → g b ≠ w
  gY : ∀ b ∈ Sh M, g b ∈ Y
  wX : w ∉ X
  ne : q - Polynomial.C w ≠ 0
  mult : M ≤ (q - Polynomial.C w).rootMultiplicity w

/-- a branch of the inverse of a continuous injection of a compact set is continuous -/
lemma inv_cont {g : ℂ → ℂ} {K : Set ℂ} (hK : IsCompact K) (hg : ContinuousOn g K) (hi : InjOn g K) :
    ∃ s : ℂ → ℂ, ContinuousOn s (g '' K) ∧ ∀ b ∈ K, s (g b) = b := by
  classical
  refine ⟨Function.invFunOn g K, ?_, fun b hb => hi (Function.invFunOn_mem ⟨b, hb, rfl⟩) hb (Function.invFunOn_eq ⟨b, hb, rfl⟩)⟩
  have hl : ∀ b ∈ K, Function.invFunOn g K (g b) = b := fun b hb =>
    hi (Function.invFunOn_mem ⟨b, hb, rfl⟩) hb (Function.invFunOn_eq ⟨b, hb, rfl⟩)
  rw [continuousOn_iff_isClosed]
  intro t ht
  refine ⟨g '' (t ∩ K), ((hK.inter_left ht).image_of_continuousOn (hg.mono inter_subset_right)).isClosed, ?_⟩
  ext y; constructor
  · rintro ⟨h1, b, hb, rfl⟩
    exact ⟨⟨b, ⟨by simpa [hl b hb] using h1, hb⟩, rfl⟩, b, hb, rfl⟩
  · rintro ⟨⟨b, ⟨h1, hb⟩, rfl⟩, h2⟩
    exact ⟨by simpa [hl b hb] using h1, h2⟩

lemma _root_.MLC.Cusp.Univ.open_image {X : Set ℂ} {P : ℂ → ℂ} (h : Univ X P) (hX : IsOpen X) {U : Set ℂ} (hU : IsOpen U) (hU1 : U ⊆ ball 0 1) :
    IsOpen (P '' U) := by
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨z, hz, rfl⟩
  have hz1 := hU1 hz
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 hX _ (h.maps hz1)
  obtain ⟨s, h1, h2, h3, h4⟩ := h.disk_section hr hb (mem_ball1.1 hz1) (mem_ball_self hr)
  have h5 : ContinuousAt s (P z) := (h1.differentiableAt (ball_mem_nhds _ hr)).continuousAt
  filter_upwards [h5 (hU.mem_nhds (by rw [h4]; exact hz)), ball_mem_nhds _ hr] with y hy1 hy2 using ⟨s y, hy1, h3 y hy2⟩

/-- a compact set of the base is covered by a compact set -/
lemma _root_.MLC.Cusp.Univ.compact_cover {X : Set ℂ} {P : ℂ → ℂ} (h : Univ X P) (hX : IsOpen X) (hc : IsPreconnected X) {K : Set ℂ} (hK : IsCompact K)
    (hKX : K ⊆ X) : ∃ R < 1, ∀ y ∈ K, ∃ u : ℂ, ‖u‖ ≤ R ∧ P u = y := by
  have hR : ∀ n : ℕ, (1 : ℝ) - 1 / (n + 1) < 1 := fun n => by
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith
  obtain ⟨n, hn⟩ := hK.elim_directed_cover (fun n : ℕ => P '' ball 0 (1 - 1 / ((n : ℝ) + 1)))
    (fun n => h.open_image hX isOpen_ball (ball_subset_ball (hR n).le)) (fun y hy => by
      obtain ⟨z, hz, rfl⟩ := h.surj hX hc y (hKX hy)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (mem_ball1.1 hz))
      exact mem_iUnion.2 ⟨n, z, mem_ball_zero_iff.2 (by linarith), rfl⟩)
    (Monotone.directed_le fun m n hmn => image_mono (ball_subset_ball (by
      have : (1 : ℝ) / (n + 1) ≤ 1 / (m + 1) := one_div_le_one_div_of_le (by positivity) (by gcongr)
      linarith)))
  exact ⟨_, hR n, fun y hy => by obtain ⟨u, hu, e⟩ := hn hy; exact ⟨u, (mem_ball_zero_iff.1 hu).le, e⟩⟩

variable {X Y : Set ℂ} {q : Polynomial ℂ} {g : ℂ → ℂ} {M : ℕ} {w : ℂ}

/-- A shortest path with nonzero winding number, moved to a radius of the disk. -/
lemma exists_shortest (H : WindData X Y q g M w) {P Φ ℓ : ℂ → ℂ} (hP : Univ Y P) (hΦ : ContinuousOn Φ (ball 0 1))
    (hΦe : ∀ z : ℂ, ‖z‖ < 1 → exp (Φ z) = P z - w) (hℓ : ContinuousOn ℓ (closedBall 0 1))
    (hℓe : ∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = g b - w) {u₀ v₀ b₀ b₀' : ℂ} (hu₀ : ‖u₀‖ < 1) (hv₀ : ‖v₀‖ < 1) (hb₀ : b₀ ∈ Sh M) (hb₀' : b₀' ∈ Sh M)
    (e₀ : P u₀ = g b₀) (e₀' : P v₀ = g b₀') (hbad : Φ v₀ - Φ u₀ ≠ ℓ b₀' - ℓ b₀) :
    ∃ (Q Θ : ℂ → ℂ) (R : ℝ) (b b' : ℂ), Univ Y Q ∧ ContinuousOn Θ (ball 0 1) ∧ (∀ z : ℂ, ‖z‖ < 1 → exp (Θ z) = Q z - w) ∧ 0 ≤ R ∧ R < 1 ∧
      b ∈ Sh M ∧ b' ∈ Sh M ∧ Q 0 = g b ∧ Q R = g b' ∧ Θ R - Θ 0 ≠ ℓ b' - ℓ b ∧ dd 0 (R : ℂ) ≤ dd u₀ v₀ ∧
      ∀ x y c c' : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → c ∈ Sh M → c' ∈ Sh M → Q x = g c → Q y = g c' → Θ y - Θ x ≠ ℓ c' - ℓ c → dd 0 (R : ℂ) ≤ dd x y := by
  have hM := H.M_pos
  have hsub : Sh M ⊆ closedBall 0 1 := fun b hb => mem_closedBall_zero_iff.2 (Sh_norm hM hb).1
  have hcomp : IsCompact (g '' Sh M) := (isCompact_Sh hM).image_of_continuousOn (H.gc.mono hsub)
  obtain ⟨R₀, hR₀, hcov⟩ := hP.compact_cover H.open_Y H.conn_Y hcomp (by rintro _ ⟨b, hb, rfl⟩; exact H.gY b hb)
  obtain ⟨R₁, hR₁, hR₁'⟩ := norm_le_of_dd (S := dd u₀ v₀) hR₀
  -- differences that are not equal differ by `2π`
  have hgap : ∀ x y c c' : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → c ∈ Sh M → c' ∈ Sh M → P x = g c → P y = g c' → Φ y - Φ x ≠ ℓ c' - ℓ c →
      2 * π ≤ ‖Φ y - Φ x - (ℓ c' - ℓ c)‖ := fun x y c c' hx hy hc hc' h1 h2 h3 => by
    refine two_pi_le ?_ (sub_ne_zero.2 h3)
    have k1 := sub_ne_zero.2 (H.gw c (Sh_norm hM hc).1)
    have k2 := sub_ne_zero.2 (H.gw c' (Sh_norm hM hc').1)
    rw [exp_sub, exp_sub, exp_sub, hΦe y hy, hΦe x hx, hℓe _ (Sh_norm hM hc').1, hℓe _ (Sh_norm hM hc).1, h1, h2]
    field_simp
  let A : Set (ℂ × ℂ × ℂ × ℂ) := (closedBall 0 R₀ ×ˢ closedBall 0 R₁ ×ˢ Sh M ×ˢ Sh M)
  have hA : IsCompact A := (isCompact_closedBall _ _).prod ((isCompact_closedBall _ _).prod ((isCompact_Sh hM).prod (isCompact_Sh hM)))
  have hA1 : ∀ x ∈ A, x.1 ∈ ball (0 : ℂ) 1 := fun x hx => closedBall_subset_ball hR₀ hx.1
  have hA2 : ∀ x ∈ A, x.2.1 ∈ ball (0 : ℂ) 1 := fun x hx => closedBall_subset_ball hR₁ hx.2.1
  have hA3 : ∀ x ∈ A, x.2.2.1 ∈ closedBall (0 : ℂ) 1 := fun x hx => hsub hx.2.2.1
  have hA4 : ∀ x ∈ A, x.2.2.2 ∈ closedBall (0 : ℂ) 1 := fun x hx => hsub hx.2.2.2
  have c1 : ContinuousOn (fun x : ℂ × ℂ × ℂ × ℂ => P x.1 - g x.2.2.1) A :=
    (hP.diff.continuousOn.comp (by fun_prop) hA1).sub (H.gc.comp (by fun_prop) hA3)
  have c2 : ContinuousOn (fun x : ℂ × ℂ × ℂ × ℂ => P x.2.1 - g x.2.2.2) A :=
    (hP.diff.continuousOn.comp (by fun_prop) hA2).sub (H.gc.comp (by fun_prop) hA4)
  have c3 : ContinuousOn (fun x : ℂ × ℂ × ℂ × ℂ => ‖Φ x.2.1 - Φ x.1 - (ℓ x.2.2.2 - ℓ x.2.2.1)‖) A :=
    (((hΦ.comp (by fun_prop) hA2).sub (hΦ.comp (by fun_prop) hA1)).sub
      ((hℓ.comp (by fun_prop) hA4).sub (hℓ.comp (by fun_prop) hA3))).norm
  have c4 : ContinuousOn (fun x : ℂ × ℂ × ℂ × ℂ => dd x.1 x.2.1) A :=
    dd_continuousOn.comp (f := fun x : ℂ × ℂ × ℂ × ℂ => (x.1, x.2.1)) (by fun_prop) fun x hx => ⟨hA1 x hx, hA2 x hx⟩
  let B : Set (ℂ × ℂ × ℂ × ℂ) := A ∩ (fun x => ((P x.1 - g x.2.2.1, P x.2.1 - g x.2.2.2), ‖Φ x.2.1 - Φ x.1 - (ℓ x.2.2.2 - ℓ x.2.2.1)‖)) ⁻¹'
    (({0} ×ˢ {0}) ×ˢ Ici (2 * π))
  have hB : IsCompact B := hA.of_isClosed_subset
    (((c1.prodMk c2).prodMk c3).preimage_isClosed_of_isClosed hA.isClosed
      ((isClosed_singleton.prod isClosed_singleton).prod isClosed_Ici)) inter_subset_left
  -- every bad pair can be moved into `B`
  have hmove : ∀ x y c c' : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → c ∈ Sh M → c' ∈ Sh M → P x = g c → P y = g c' → Φ y - Φ x ≠ ℓ c' - ℓ c →
      dd x y ≤ dd u₀ v₀ → ∃ x' y', (x', y', c, c') ∈ B ∧ dd x' y' = dd x y := fun x y c c' hx hy hc hc' h1 h2 h3 h4 => by
    obtain ⟨x', hx', e1⟩ := hcov (g c) ⟨c, hc, rfl⟩
    have hx'1 : ‖x'‖ < 1 := by linarith
    obtain ⟨γ, k1, k2, k3, k4, k5⟩ := transfer hP hP hx hx'1 (by rw [e1, h1])
    have hy' := mem_ball1.1 (k2 (mem_ball1.2 hy))
    have e2 : dd x' (γ y) = dd x y := by rw [← k4, k5 x y hx hy]
    have e3 : Φ (γ y) - Φ x' = Φ y - Φ x := by
      rw [← k4]
      exact log_unique (S := ball (0 : ℂ) 1) (convex_ball _ _).isPreconnected (L₁ := fun z => Φ (γ z)) (hΦ.comp k1.continuousOn k2) hΦ
        (fun z hz => by rw [hΦe _ (mem_ball1.1 (k2 hz)), hΦe _ (mem_ball1.1 hz), k3 z (mem_ball1.1 hz)]) (mem_ball1.2 hx) (mem_ball1.2 hy)
    refine ⟨x', γ y, ⟨⟨mem_closedBall_zero_iff.2 hx', mem_closedBall_zero_iff.2 (hR₁' _ _ hx' hy' (e2 ▸ h4)), hc, hc'⟩,
      ⟨⟨by simp [e1], by simp [k3 y hy, h2]⟩, ?_⟩⟩, e2⟩
    simp only [mem_Ici]; rw [e3]; exact hgap x y c c' hx hy hc hc' h1 h2 h3
  obtain ⟨x₁, y₁, hB₁, hd₁⟩ := hmove _ _ _ _ hu₀ hv₀ hb₀ hb₀' e₀ e₀' hbad le_rfl
  obtain ⟨⟨u, v, b, b'⟩, hm, hmin⟩ := hB.exists_isMinOn ⟨_, hB₁⟩ (c4.mono inter_subset_left)
  obtain ⟨hmA, ⟨hm1, hm2⟩, hm3⟩ := hm
  simp only [mem_singleton_iff, sub_eq_zero, mem_Ici] at hm1 hm2 hm3
  have hu : ‖u‖ < 1 := mem_ball1.1 (hA1 _ hmA)
  have hv : ‖v‖ < 1 := mem_ball1.1 (hA2 _ hmA)
  have hle : dd u v ≤ dd u₀ v₀ := by
    have := hmin hB₁; simp only [mem_ofPred_eq] at this; rw [hd₁] at this; exact this
  have hne : Φ v - Φ u ≠ ℓ b' - ℓ b := fun h => by
    rw [h, sub_self, norm_zero] at hm3; linarith [Real.pi_pos]
  have hmin' : ∀ x y c c' : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → c ∈ Sh M → c' ∈ Sh M → P x = g c → P y = g c' → Φ y - Φ x ≠ ℓ c' - ℓ c →
      dd u v ≤ dd x y := fun x y c c' hx hy hc hc' h1 h2 h3 => by
    rcases le_or_gt (dd x y) (dd u₀ v₀) with h | h
    · obtain ⟨x', y', h4, h5⟩ := hmove x y c c' hx hy hc hc' h1 h2 h3 h
      have := hmin h4; simp only [mem_ofPred_eq] at this; rw [h5] at this; exact this
    · linarith
  -- move to a radius
  set t := mob (-u) v with ht
  have ht1 : ‖t‖ < 1 := mob_neg_lt hu hv
  obtain ⟨ζ, hζ, hζt⟩ : ∃ ζ : ℂ, ‖ζ‖ = 1 ∧ ζ * (‖t‖ : ℂ) = t := by
    by_cases h0 : t = 0
    · exact ⟨1, by simp, by simp [h0]⟩
    · have hn : (‖t‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 h0
      refine ⟨t / ‖t‖, ?_, div_mul_cancel₀ _ hn⟩
      rw [norm_div, norm_real, norm_norm, div_self (norm_ne_zero_iff.2 h0)]
  have hζm : MapsTo (fun z => ζ * z) (ball (0 : ℂ) 1) (ball 0 1) := fun z hz => by
    rw [mem_ball1] at hz ⊢; rwa [norm_mul, hζ, one_mul]
  have hζl : ∀ z : ℂ, ‖z‖ < 1 → ‖ζ * z‖ < 1 := fun z hz => mem_ball1.1 (hζm (mem_ball1.2 hz))
  have hiso : ∀ x y : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → dd (mob u (ζ * x)) (mob u (ζ * y)) = dd x y := fun x y hx hy => by
    rw [dd_mob_mob hu (hζl x hx) (hζl y hy), dd, dd]
    have : pd (ζ * x) (ζ * y) = pd x y := by
      have hz : conj ζ * ζ = 1 := by rw [conj_mul', hζ]; simp
      rw [pd, pd, ← mul_sub, norm_mul, hζ, one_mul, map_mul, show conj ζ * conj x * (ζ * y) = conj ζ * ζ * (conj x * y) by ring, hz, one_mul]
    rw [this]
  have hmv : mob u (ζ * ((‖t‖ : ℝ) : ℂ)) = v := by rw [hζt, ht, mob_neg_mob hu hv]
  have hmu : mob u (ζ * 0) = u := by rw [mul_zero, mob_zero]
  have hR1 : ‖((‖t‖ : ℝ) : ℂ)‖ < 1 := by rwa [norm_real, norm_norm]
  have hdR : dd 0 ((‖t‖ : ℝ) : ℂ) = dd u v := by rw [← hiso 0 _ (by simp) hR1, hmv, hmu]
  have hT : ∀ z : ℂ, ‖z‖ < 1 → ‖mob u (ζ * z)‖ < 1 := fun z hz => norm_mob_lt hu (hζl z hz)
  refine ⟨fun z => P (mob u (ζ * z)), fun z => Φ (mob u (ζ * z)), ‖t‖, b, b', univ_rot (univ_mob hP hu) hζ, ?_, fun z hz => hΦe _ (hT z hz),
    norm_nonneg _, ht1, hmA.2.2.1, hmA.2.2.2, by simp only [hmu, hm1], by simp only [hmv, hm2], by simp only [hmu, hmv]; exact hne,
    by rw [hdR]; exact hle, fun x y c c' hx hy hc hc' h1 h2 h3 => ?_⟩
  · exact hΦ.comp ((differentiableOn_mob hu).continuousOn.comp (by fun_prop) hζm) ((mapsTo_mob hu).comp hζm)
  · rw [hdR, ← hiso x y hx hy]
    exact hmin' _ _ c c' (hT x hx) (hT y hy) hc hc' h1 h2 h3

end Short
end MLC.ArmLoop

end PartD
