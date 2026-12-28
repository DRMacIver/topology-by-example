/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Coordinates
public import MLC.AreaMap.Vertex

@[expose] public section

/-! # AreaMap, Motion

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 12. Lemma 5.1(c) -/

/-- In `H` every periodic point is on the attracting cycle or repelling. -/
lemma dich {c w z : ℂ} {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (hw : minimalPeriod (f c) w = n) (h : ‖m n c w‖ < 1)
    (hz : (f c)^[p] z = z) : (∃ i : ℕ, (f c)^[i] w = z) ∧ ‖m p c z‖ < 1 ∨ 1 < ‖m p c z‖ := by
  by_cases hi : ∃ i : ℕ, (f c)^[i] w = z
  · refine Or.inl ⟨hi, ?_⟩
    obtain ⟨i, rfl⟩ := hi
    have hwn := fix_of_period hw
    have h1 : minimalPeriod (f c) ((f c)^[i] w) = n := by rw [minimalPeriod_apply_iterate (mk_mem_periodicPts hn hwn), hw]
    obtain ⟨q, rfl⟩ : n ∣ p := by rw [← h1]; exact IsPeriodicPt.minimalPeriod_dvd hz
    have hq : q ≠ 0 := by rintro rfl; omega
    rw [m_mul (iter_fix hwn i), norm_pow, m_iter hwn]
    exact pow_lt_one₀ (norm_nonneg _) h hq
  · push Not at hi
    exact Or.inr (repelling hn hp hwn' h hz hi)
where hwn' := fix_of_period hw

/-- **The vertices repel** in `H` ([Jas26b, Lemma 5.1(c)] for the parent cycle): no hypothesis besides the existence of the attracting cycle. -/
theorem vertices_repel {c w v : ℂ} {n nm : ℕ} (hn : 0 < n) (hnm : 0 < nm) (hne : nm ≠ n) (hw : minimalPeriod (f c) w = n) (h : ‖m n c w‖ < 1)
    (hv : minimalPeriod (f c) v = nm) : 1 < ‖m nm c v‖ := by
  rcases dich hn hnm hw h (fix_of_period hv) with ⟨⟨i, rfl⟩, -⟩ | h1
  · rw [minimalPeriod_apply_iterate (mk_mem_periodicPts hn (fix_of_period hw)), hw] at hv
    exact absurd hv.symm hne
  · exact h1


/-- If no point of period `p` over a compact disk is neutral, the multipliers of the repelling ones stay away from `1`. -/
lemma away_one {ψ : ℂ → ℂ} {p : ℕ} (hp : 0 < p) {s : ℝ} (hψ : ContinuousOn ψ (closedBall 0 s))
    (hd : ∀ μ ∈ closedBall (0 : ℂ) s, ∀ z, (f (ψ μ))^[p] z = z → ‖m p (ψ μ) z‖ ≠ 1) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ μ ∈ closedBall (0 : ℂ) s, ∀ z, (f (ψ μ))^[p] z = z → 1 ≤ ‖m p (ψ μ) z‖ → δ ≤ ‖m p (ψ μ) z - 1‖ := by
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : ℂ) s).exists_bound_of_continuousOn hψ
  set R := max 3 B
  set X : Set (ℂ × ℂ) := closedBall (0 : ℂ) s ×ˢ closedBall (0 : ℂ) R
  have hX : IsCompact X := (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
  have hψ1 : ContinuousOn (fun q : ℂ × ℂ => ψ q.1) X := hψ.comp continuousOn_fst fun q (hq : q ∈ X) => hq.1
  have hψ2 : ContinuousOn (fun q : ℂ × ℂ => (ψ q.1, q.2)) X := hψ1.prodMk continuousOn_snd
  have hmc : ContinuousOn (fun q : ℂ × ℂ => m p (ψ q.1) q.2) X :=
    Continuous.comp_continuousOn (g := fun q : ℂ × ℂ => m p q.1 q.2) (f := fun q : ℂ × ℂ => (ψ q.1, q.2)) (contDiff_m p).continuous hψ2
  have hJc : ContinuousOn (fun q : ℂ × ℂ => (f (ψ q.1))^[p] q.2 - q.2) X :=
    (Continuous.comp_continuousOn (g := J p) (f := fun q : ℂ × ℂ => (ψ q.1, q.2)) (contDiff_J p).continuous hψ2).sub continuousOn_snd
  set K : Set (ℂ × ℂ) := (X ∩ (fun q : ℂ × ℂ => (f (ψ q.1))^[p] q.2 - q.2) ⁻¹' {0}) ∩ (X ∩ (fun q : ℂ × ℂ => ‖m p (ψ q.1) q.2‖) ⁻¹' Ici 1)
  have hK : IsCompact K :=
    (hX.of_isClosed_subset (hJc.preimage_isClosed_of_isClosed hX.isClosed isClosed_singleton) inter_subset_left).inter_right
      (hmc.norm.preimage_isClosed_of_isClosed hX.isClosed isClosed_Ici)
  have hKm : ∀ μ ∈ closedBall (0 : ℂ) s, ∀ z, (f (ψ μ))^[p] z = z → 1 ≤ ‖m p (ψ μ) z‖ → (μ, z) ∈ K := fun μ hμ z h2 h3 => by
    have h4 : (μ, z) ∈ X := mk_mem_prod hμ (by
      rw [mem_closedBall_zero_iff]; exact periodic_le hp h2 (le_max_left _ _) ((hB μ hμ).trans (le_max_right _ _)))
    exact ⟨⟨h4, sub_eq_zero.2 h2⟩, h4, h3⟩
  rcases K.eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, fun μ hμ z h2 h3 => by have := hKm μ hμ z h2 h3; rw [h0] at this; exact absurd this (notMem_empty _)⟩
  · have hc : ContinuousOn (fun q : ℂ × ℂ => ‖m p (ψ q.1) q.2 - 1‖) K :=
      ((hmc.mono fun q (hq : q ∈ K) => hq.1.1).sub continuousOn_const).norm
    obtain ⟨q, hq, hqm⟩ := hK.exists_isMinOn h0 hc
    have h5 := hd q.1 hq.1.1.1 q.2 (sub_eq_zero.1 hq.1.2)
    have h6 : ∀ x ∈ K, ‖m p (ψ q.1) q.2 - 1‖ ≤ ‖m p (ψ x.1) x.2 - 1‖ := fun x hx => hqm hx
    generalize m p (ψ q.1) q.2 = v at h5 h6
    have h7 : v ≠ 1 := fun e => h5 (by rw [e, norm_one])
    exact ⟨‖v - 1‖, norm_pos_iff.2 (sub_ne_zero.2 h7), fun μ hμ z h2 h3 => h6 (μ, z) (hKm μ hμ z h2 h3)⟩

/-- Continuation from the center of the disk. -/
lemma motion_zero {ψ : ℂ → ℂ} {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (hcyc : ∀ μ ∈ ball (0 : ℂ) 1, ∃ w, minimalPeriod (f (ψ μ)) w = n ∧ ‖m n (ψ μ) w‖ < 1) {z₀ : ℂ}
    (hz : minimalPeriod (f (ψ 0)) z₀ = p) (h1 : 1 < ‖m p (ψ 0) z₀‖) :
    ∃ ζ, Branch ψ p (ball 0 1) ζ ∧ ζ 0 = z₀ ∧ ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m p (ψ μ) (ζ μ)‖ := by
  have hd : ∀ μ ∈ ball (0 : ℂ) 1, ∀ z, (f (ψ μ))^[p] z = z → ‖m p (ψ μ) z‖ ≠ 1 := fun μ hμ z hz' e => by
    obtain ⟨w, h2, h3⟩ := hcyc μ hμ
    rcases dich hn hp h2 h3 hz' with ⟨-, h⟩ | h <;> linarith
  -- along a branch the point stays repelling
  have hrep : ∀ r, 0 < r → r ≤ 1 → ∀ φ, Branch ψ p (ball 0 r) φ → φ 0 = z₀ → ∀ μ ∈ ball (0 : ℂ) r, 1 < ‖m p (ψ μ) (φ μ)‖ := by
    intro r hr hr1 φ hφ h0 μ hμ
    have hsub : ball (0 : ℂ) r ⊆ ball 0 1 := ball_subset_ball hr1
    by_contra! hle
    have hc : ContinuousOn (fun μ => ‖m p (ψ μ) (φ μ)‖) (ball 0 r) :=
      (analyticAt_mult isOpen_ball (hψ.mono hsub) hφ.diff).continuousOn.norm
    obtain ⟨ν, hν, hν1⟩ := (convex_ball (0 : ℂ) r).isPreconnected.intermediate_value hμ (mem_ball_self hr) hc
      (show (1 : ℝ) ∈ Icc ‖m p (ψ μ) (φ μ)‖ ‖m p (ψ 0) (φ 0)‖ from ⟨hle, by rw [h0]; exact h1.le⟩)
    exact hd ν (hsub hν) _ (fix_of_period (hφ.per ν hν)) hν1
  -- branches on smaller disks
  have hex : ∀ s, 0 < s → s < 1 → ∃ φ, Branch ψ p (ball 0 s) φ ∧ φ 0 = z₀ := by
    intro s hs hs1
    have hcs : closedBall (0 : ℂ) s ⊆ ball 0 1 := closedBall_subset_ball hs1
    obtain ⟨δ, hδ, hδ'⟩ := away_one hp (hψ.continuousOn.mono hcs) fun μ hμ => hd μ (hcs hμ)
    refine continuation hp hs hs1 hδ hψ hz (hδ' 0 (mem_closedBall_self hs.le) z₀ (fix_of_period hz) h1.le) ?_
    intro r' hr' hr's φ hφ h0 μ hμ
    exact hδ' μ (ball_subset_closedBall (ball_subset_ball hr's hμ)) _ (fix_of_period (hφ.per μ hμ))
      (hrep r' hr' (hr's.trans hs1.le) φ hφ h0 μ hμ).le
  choose! φ hφ hφ0 using hex
  have hagree : ∀ s, 0 < s → s < 1 → ∀ s', 0 < s' → s' < 1 → ∀ μ ∈ ball (0 : ℂ) s, μ ∈ ball (0 : ℂ) s' → φ s μ = φ s' μ := by
    have : ∀ s, 0 < s → s < 1 → ∀ s', s ≤ s' → s' < 1 → ∀ μ ∈ ball (0 : ℂ) s, φ s μ = φ s' μ := by
      intro s hs hs1 s' hss hs1' μ hμ
      have hs' := hs.trans_le hss
      refine Root.unique isOpen_ball (convex_ball (0 : ℂ) s).isPreconnected (hψ.mono (ball_subset_ball hs1.le)) (hφ s hs hs1).root
        ((hφ s' hs' hs1').root.mono (ball_subset_ball hss)) (mem_ball_self hs) (by rw [hφ0 s hs hs1, hφ0 s' hs' hs1']) ?_ hμ
      rw [hφ0 s hs hs1]; intro e; rw [e, norm_one] at h1; exact lt_irrefl _ h1
    intro s hs hs1 s' hs' hs1' μ hμ hμ'
    rcases le_total s s' with h | h
    · exact this s hs hs1 s' h hs1' μ hμ
    · exact (this s' hs' hs1' s h hs1 μ hμ').symm
  set ζ : ℂ → ℂ := fun μ => φ ((1 + ‖μ‖) / 2) μ
  have hζ : ∀ s, 0 < s → s < 1 → ∀ μ ∈ ball (0 : ℂ) s, ζ μ = φ s μ := fun s hs hs1 μ hμ => by
    rw [mem_ball_zero_iff] at hμ
    have h2 : ‖μ‖ < 1 := hμ.trans hs1
    have h3 := norm_nonneg μ
    exact hagree _ (by positivity) (by linarith) s hs hs1 μ (by rw [mem_ball_zero_iff]; linarith) (by rwa [mem_ball_zero_iff])
  have hcov : ∀ μ ∈ ball (0 : ℂ) 1, ∃ s, 0 < s ∧ s < 1 ∧ μ ∈ ball (0 : ℂ) s := fun μ hμ => by
    rw [mem_ball_zero_iff] at hμ
    have h3 := norm_nonneg μ
    exact ⟨(1 + ‖μ‖) / 2, by positivity, by linarith, by rw [mem_ball_zero_iff]; linarith⟩
  refine ⟨ζ, ⟨fun μ hμ => ?_, fun μ hμ => ?_⟩, ?_, fun μ hμ => ?_⟩
  · obtain ⟨s, hs, hs1, hμs⟩ := hcov μ hμ
    exact (((hφ s hs hs1).diff.differentiableAt (isOpen_ball.mem_nhds hμs)).congr_of_eventuallyEq
      (Filter.eventually_of_mem (isOpen_ball.mem_nhds hμs) (hζ s hs hs1))).differentiableWithinAt
  · obtain ⟨s, hs, hs1, hμs⟩ := hcov μ hμ
    rw [hζ s hs hs1 μ hμs]; exact (hφ s hs hs1).per μ hμs
  · rw [hζ (1 / 2) (by norm_num) (by norm_num) 0 (mem_ball_self (by norm_num)), hφ0 _ (by norm_num) (by norm_num)]
  · obtain ⟨s, hs, hs1, hμs⟩ := hcov μ hμ
    rw [hζ s hs hs1 μ hμs]; exact hrep s hs hs1.le _ (hφ s hs hs1) (hφ0 s hs hs1) μ hμs

/-- the automorphism of the disk that takes `0` to `a` -/
noncomputable def mob (a z : ℂ) : ℂ := (z + a) / (1 + conj a * z)

lemma mob_den {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) : 1 + conj a * z ≠ 0 := fun h => by
  have h1 : ‖conj a * z‖ = 1 := by rw [show conj a * z = -1 by linear_combination h]; simp
  rw [norm_mul, RCLike.norm_conj] at h1
  nlinarith [norm_nonneg a, norm_nonneg z]

lemma mob_mem {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) : ‖mob a z‖ < 1 := by
  have h1 : ‖1 + conj a * z‖ ^ 2 - ‖z + a‖ ^ 2 = (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) := by
    simp only [Complex.sq_norm, normSq_apply]; simp; ring
  have h2 := mul_pos (one_sub_pos ha) (one_sub_pos hz)
  have h3 := norm_pos_iff.2 (mob_den ha hz)
  rw [mob, norm_div, div_lt_one h3]
  exact lt_of_pow_lt_pow_left₀ 2 h3.le (by linarith)

lemma mob_inv {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) : mob a (mob (-a) z) = z := by
  have h1 := mob_den (a := -a) (by simpa using ha) hz
  have h2 := mob_den ha (mob_mem (a := -a) (by simpa using ha) hz)
  have h3 : mob (-a) z * (1 + conj (-a) * z) = z + -a := div_mul_cancel₀ _ h1
  rw [mob, div_eq_iff h2]
  simp only [map_neg] at h3
  linear_combination h3

/-- **[Jas26b, Lemma 5.1(c)]**, first two statements: every cycle of `f_c` other than the attracting one is repelling, and it moves holomorphically
with `c ∈ H = ψ(𝔻)`, over all of `H` and with its exact period. (The third statement, on `∂D_i`, is proved for the vertices, see `lemma_5_2a`.) -/
theorem lemma_5_1c {ψ : ℂ → ℂ} {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (hcyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = n ∧ m n (ψ μ) z = μ) {μ₀ z₀ : ℂ} (hμ₀ : ‖μ₀‖ < 1)
    (hz : minimalPeriod (f (ψ μ₀)) z₀ = p)
    (hne : ∀ w, minimalPeriod (f (ψ μ₀)) w = n → m n (ψ μ₀) w = μ₀ → ∀ i : ℕ, (f (ψ μ₀))^[i] w ≠ z₀) :
    1 < ‖m p (ψ μ₀) z₀‖ ∧ ∃ ζ, Branch ψ p (ball 0 1) ζ ∧ ζ μ₀ = z₀ ∧ ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m p (ψ μ) (ζ μ)‖ := by
  have h1 : 1 < ‖m p (ψ μ₀) z₀‖ := by
    obtain ⟨w, h2, h3⟩ := hcyc μ₀ hμ₀
    exact repelling hn hp (fix_of_period h2) (by rwa [h3]) (fix_of_period hz) (hne w h2 h3)
  have hmd : ∀ a : ℂ, ‖a‖ < 1 → DifferentiableOn ℂ (mob a) (ball 0 1) := fun a ha z hz => by
    have hd := mob_den ha (by simpa using hz)
    have h1 : DifferentiableAt ℂ (fun z : ℂ => z + a) z := by fun_prop
    have h2 : DifferentiableAt ℂ (fun z : ℂ => 1 + conj a * z) z := by fun_prop
    exact (h1.fun_div h2 hd).differentiableWithinAt
  have hmm : ∀ a : ℂ, ‖a‖ < 1 → MapsTo (mob a) (ball 0 1) (ball 0 1) := fun a ha z hz => by
    rw [mem_ball_zero_iff] at hz ⊢; exact mob_mem ha hz
  have h0 : mob μ₀ 0 = μ₀ := by simp [mob]
  obtain ⟨ζ, h2, h3, h4⟩ := motion_zero (ψ := fun z => ψ (mob μ₀ z)) hn hp (hψ.comp (hmd μ₀ hμ₀) (hmm μ₀ hμ₀)) (fun μ hμ => by
      have h5 := mob_mem hμ₀ (z := μ) (by simpa using hμ)
      obtain ⟨w, a, b⟩ := hcyc _ h5
      exact ⟨w, a, by rw [b]; exact h5⟩) (by simp only [h0]; exact hz) (by simp only [h0]; exact h1)
  have hneg : ‖-μ₀‖ < 1 := by rwa [norm_neg]
  refine ⟨h1, fun μ => ζ (mob (-μ₀) μ), ⟨h2.diff.comp (hmd _ hneg) (hmm _ hneg), fun μ hμ => ?_⟩, ?_, fun μ hμ => ?_⟩
  · have := h2.per _ (hmm _ hneg hμ)
    simp only [mob_inv hμ₀ (show ‖μ‖ < 1 by simpa using hμ)] at this
    exact this
  · have : mob (-μ₀) μ₀ = 0 := by simp [mob]
    simp only [this, h3]
  · have := h4 _ (hmm _ hneg hμ)
    simp only [mob_inv hμ₀ (show ‖μ‖ < 1 by simpa using hμ)] at this
    exact this

/-! ## 13. Lemma 5.2(a) -/

lemma Land.radial {φ : ℂ → ℂ} {y : ℂ} (h : Land φ y) : Tendsto (fun t : ℝ => φ t) (𝓝[<] 1) (𝓝 y) := by
  have h1 : Tendsto (fun t : ℝ => (1 - t, I)) (𝓝[<] 1) (𝓝[>] 0 ×ˢ 𝓝 I) := by
    refine Tendsto.prodMk (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩) tendsto_const_nhds
    · have : Tendsto (fun t : ℝ => 1 - t) (𝓝 1) (𝓝 (1 - 1)) := (by fun_prop : Continuous fun t : ℝ => 1 - t).tendsto 1
      rw [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact sub_pos.2 (mem_Iio.1 ht)
  refine ((h I (by simp)).comp h1).congr fun t => ?_
  simp only [comp_apply, CB.pt]
  congr 1; push_cast; linear_combination (1 - (t : ℂ)) * I_mul_I

lemma Land.unique {φ : ℂ → ℂ} {y y' : ℂ} (h : Land φ y) (h' : Land φ y') : y = y' := tendsto_nhds_unique h.radial h'.radial


/-- The arm of `D_i` lands at `f^i(y)`, if the arm of `D_0` lands at `y`. -/
lemma Coords.land {c μ y : ℂ} {n : ℕ} {Φ : ℕ → ℂ → ℂ} (h : Coords c n μ Φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) (hy : Land (Φ 0) y) {i : ℕ} (hi : i < n) :
    Land (Φ i) ((f c)^[i] y) ∧ (f c)^[i] y ∈ frontier (Φ i '' ball 0 1) := by
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · obtain ⟨y', -, h2, h3⟩ := (h.cb hn hμ hi).exists_land hn hμ
    have : y = y' := hy.unique h3
    exact ⟨hy, by rw [this]; exact h2⟩
  · obtain ⟨y', -, h2, h3⟩ := (h.cb hn hμ hi).exists_land hn hμ
    have hβ : 0 < bet μ := one_pos.trans (bet_gt hμ)
    have hne : ∀ᶠ t : ℝ in 𝓝[>] 0, (t : ℂ) ≠ 0 := by
      filter_upwards [self_mem_nhdsWithin] with t ht using ofReal_ne_zero.2 (ne_of_gt ht)
    have h4 := tendsto_quot (BG_deriv hμ).2 (BG_deriv hμ).1 tendsto_ofReal_zero hne I
    have h5 : Tendsto (fun t : ℝ => Φ i (Bl μ (CB.pt t I))) (𝓝[>] 0) (𝓝 y') := by
      have h8 : 0 < ((bet μ : ℂ) * I).im := by rw [im_ofReal_mul, I_im, mul_one]; exact hβ
      have h9 : Tendsto (fun t : ℝ => (t, BG μ (t * I) / t)) (𝓝[>] 0) (𝓝[>] 0 ×ˢ 𝓝 ((bet μ : ℂ) * I)) := tendsto_id.prodMk h4
      refine (Tendsto.comp (g := fun p : ℝ × ℂ => Φ i (CB.pt p.1 p.2)) (f := fun t : ℝ => (t, BG μ (t * I) / t)) (h3 _ h8) h9).congr' ?_
      filter_upwards [hne] with t ht
      simp only [comp_apply, CB.pt]
      rw [mul_assoc I (t : ℂ) I, BG_eq, mul_assoc I (t : ℂ), mul_div_cancel₀ _ ht]
    have h6 : Tendsto (fun t : ℝ => (f c)^[i] (Φ 0 (CB.pt t I))) (𝓝[>] 0) (𝓝 ((f c)^[i] y)) :=
      by
        have a1 : Tendsto (fun t : ℝ => (t, I)) (𝓝[>] 0) (𝓝[>] 0 ×ˢ 𝓝 I) := Tendsto.prodMk tendsto_id tendsto_const_nhds
        have a2 : 0 < I.im := by rw [I_im]; exact one_pos
        have a3 : Tendsto (fun t : ℝ => Φ 0 (CB.pt t I)) (𝓝[>] 0) (𝓝 y) :=
          Tendsto.comp (g := fun p : ℝ × ℂ => Φ 0 (CB.pt p.1 p.2)) (f := fun t : ℝ => (t, I)) (hy I a2) a1
        exact ((continuous_iter c i).tendsto y).comp a3
    have h7 : (f c)^[i] y = y' := by
      refine tendsto_nhds_unique h6 (h5.congr' ?_)
      obtain ⟨r, hr, hr'⟩ := CB.pt_ev (w₀ := I) (by simp)
      filter_upwards [hr'] with t ht
      rw [h.iter0 hμ hi0 hi.le (ht I (mem_ball_self hr)), Nat.mod_eq_of_lt hi]
    rw [h7]; exact ⟨h3, h2⟩

/-- PROVED (`CoverFacts.jordanFact`): the closed basins are Jordan disks, so the coordinate extends to a homeomorphism of the closed disk (Carathéodory);
[Milnor 2000, Periodic orbits, external rays and the Mandelbrot set, Lemma 4.6]. It is the first statement of [Jas26b, Lemma 5.1(b)]. -/
def JordanFact : Prop := ∀ (c μ : ℂ) (n : ℕ) (φ : ℂ → ℂ), 0 < n → ‖μ‖ < 1 → CB c n μ φ →
  ∃ g : ℂ → ℂ, ContinuousOn g (closedBall 0 1) ∧ InjOn g (closedBall 0 1) ∧ EqOn g φ (ball 0 1)

/-- **Lemma 5.1(b)**, "the point with `b_i = 1` is the only fixed point of `F` on `∂D_i`": it is the landing point of the arm. -/
theorem fixed_on_frontier (hJ : JordanFact) {c μ y p : ℂ} {n : ℕ} {φ : ℂ → ℂ} (hn : 0 < n) (hμ : ‖μ‖ < 1) (h : CB c n μ φ) (hy : Land φ y)
    (hp : p ∈ frontier (φ '' ball 0 1)) (hf : (f c)^[n] p = p) : p = y := by
  obtain ⟨g, g1, g2, g3⟩ := hJ c μ n φ hn hμ h
  have hcl : closure (ball (0 : ℂ) 1) = closedBall 0 1 := closure_ball _ one_ne_zero
  have h1 : p ∈ g '' closedBall 0 1 := by
    have h2 : φ '' ball 0 1 ⊆ g '' closedBall 0 1 := by
      rintro _ ⟨b, hb, rfl⟩; exact ⟨b, ball_subset_closedBall hb, g3 hb⟩
    exact closure_minimal h2 ((isCompact_closedBall _ _).image_of_continuousOn g1).isClosed (frontier_subset_closure hp)
  obtain ⟨b, hb, rfl⟩ := h1
  have hbB : ∀ b ∈ closedBall (0 : ℂ) 1, Bl μ b ∈ closedBall (0 : ℂ) 1 := fun b hb => by
    rw [mem_closedBall_zero_iff] at hb ⊢
    rcases hb.lt_or_eq with h | h
    · have := Bl_mem hμ (b := b) (by simpa using h); rw [mem_ball_zero_iff] at this; exact this.le
    · exact (norm_Bl_eq hμ h).le
  have hBc : ContinuousOn (Bl μ) (closedBall 0 1) := fun b hb =>
    (hasDerivAt_Bl hμ (by simpa using hb)).continuousAt.continuousWithinAt
  have hconj : EqOn (fun b => (f c)^[n] (g b)) (fun b => g (Bl μ b)) (closedBall 0 1) := by
    rw [← hcl]
    refine EqOn.of_subset_closure (s := ball 0 1) (fun b hb => ?_) (by rw [hcl]; exact (continuous_iter c n).comp_continuousOn g1)
      (by rw [hcl]; exact g1.comp hBc hbB) subset_closure Subset.rfl
    rw [g3 hb, g3 (Bl_mem hμ hb), h.eqn b hb]
  have h3 := g2 (hbB b hb) hb ((hconj hb).symm.trans hf)
  have hb1 : ‖b‖ = 1 := by
    refine le_antisymm (by simpa using hb) (not_lt.1 fun hlt => ?_)
    have hbm : b ∈ ball (0 : ℂ) 1 := by simpa using hlt
    rw [h.isOpen_image.frontier_eq, g3 hbm] at hp
    exact hp.2 ⟨b, hbm, rfl⟩
  have hb0 : b ≠ 0 := norm_pos_iff.1 (by rw [hb1]; exact one_pos)
  have hb' : b = 1 := by
    rw [Bl, div_eq_iff (Bl_den_ne hμ hb1.le)] at h3
    have h4 := mul_left_cancel₀ hb0 h3
    have h5 : ((1 - μ) * (1 - conj μ)) * (b - 1) = 0 := by linear_combination h4
    exact sub_eq_zero.1 ((mul_eq_zero.1 h5).resolve_left (mul_ne_zero (one_sub_ne hμ) (one_sub_conj_ne hμ)))
  subst hb'
  refine tendsto_nhds_unique ?_ hy.radial
  have h4 : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[<] 1) (𝓝[closedBall 0 1] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Iio 1)); simpa using this
    · filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with x hx
      rw [mem_closedBall_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2.le
  refine ((g1 1 hb).tendsto.comp h4).congr' ?_
  filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with x hx
  exact g3 (by rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2)

lemma iterate_eq_iff {α : Type*} {g : α → α} {x : α} {q : ℕ} (hq : 0 < q) (h : minimalPeriod g x = q) (i j : ℕ) :
    g^[i] x = g^[j] x ↔ i ≡ j [MOD q] := by
  have h1 : ∀ i, g^[i] x = g^[i % q] x := fun i => by rw [← h, iterate_mod_minimalPeriod_eq]
  rw [h1 i, h1 j]
  exact iterate_eq_iterate_iff_of_lt_minimalPeriod (by rw [h]; exact Nat.mod_lt _ hq) (by rw [h]; exact Nat.mod_lt _ hq)

/-- **[Jas26b, Lemma 5.2(a)]**, the statements on arms and vertices (with Appendix B.4), for every `c = ψ μ` in the satellite component `H`: the arm of
`D_i` lands at the vertex `f^i(y(μ))`, a point of `∂D_i`, where `y(μ) = f^j(V μ)` with `j` independent of `μ`; the arms of `D_i` and `D_{i'}`
land at the same vertex exactly if `i ≡ i'` modulo `n₋`, so exactly `k` arms land at each vertex, those of `D_i, D_{i+n₋}, …, D_{i+(k-1)n₋}`; and
the vertex is the only one on `∂D_i`. The last statement alone uses `JordanFact`. Not included: the external rays and the alternation. -/
theorem lemma_5_2a (hP : ParabolicFact) {ψ V : ℂ → ℂ} {Φ : ℂ → ℕ → ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψ1 : AnalyticAt ℂ ψ 1)
    (hΦ : ∀ μ ∈ ball (0 : ℂ) 1, Coords (ψ μ) (k * nm) μ (Φ μ)) (hV : Branch ψ nm (ball 0 1) V)
    (hVl : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)) :
    ∃ (y : ℂ → ℂ) (j : ℕ), Branch ψ nm (ball 0 1) y ∧ ∀ μ ∈ ball (0 : ℂ) 1, y μ = (f (ψ μ))^[j] (V μ) ∧
      (∀ i < k * nm, Land (Φ μ i) ((f (ψ μ))^[i] (y μ)) ∧ (f (ψ μ))^[i] (y μ) ∈ frontier (Φ μ i '' ball 0 1)) ∧
      (∀ i i' : ℕ, (f (ψ μ))^[i] (y μ) = (f (ψ μ))^[i'] (y μ) ↔ i ≡ i' [MOD nm]) ∧
      (JordanFact → ∀ i < k * nm, ∀ l : ℕ, (f (ψ μ))^[l] (V μ) ∈ frontier (Φ μ i '' ball 0 1) → (f (ψ μ))^[l] (V μ) = (f (ψ μ))^[i] (y μ)) := by
  have hn : 0 < k * nm := by positivity
  have h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) (k * nm) μ (Φ μ 0) := fun μ hμ => (hΦ μ hμ).nb hn (by simpa using hμ)
  obtain ⟨y, hyd, hy⟩ := exists_vertex (φ := fun μ => Φ μ 0) hn hψ h
  obtain ⟨j, hj⟩ := vertex_eq hP hnm hk hξ hψ hψ1 h hV hVl hyd hy
  have hper : ∀ μ ∈ ball (0 : ℂ) 1, minimalPeriod (f (ψ μ)) (y μ) = nm := fun μ hμ => by
    rw [hj μ hμ, minimalPeriod_apply_iterate (mk_mem_periodicPts hnm (fix_of_period (hV.per μ hμ))), hV.per μ hμ]
  refine ⟨y, j, ⟨hyd, hper⟩, fun μ hμ => ?_⟩
  have hμn : ‖μ‖ < 1 := by simpa using hμ
  have hl := fun i (hi : i < k * nm) => (hΦ μ hμ).land hn hμn (hy μ hμ).2.1 hi
  refine ⟨hj μ hμ, hl, fun i i' => iterate_eq_iff hnm (hper μ hμ) i i', fun hJ i hi l hm => ?_⟩
  refine fixed_on_frontier hJ hn hμn ((hΦ μ hμ).cb hn hμn hi) (hl i hi).1 hm (iter_fix ?_ l)
  rw [mul_comm, iterate_mul, iterate_fixed (fix_of_period (hV.per μ hμ))]

/-! ### The field `touch` of `Delay.Sat` -/

lemma Gr_of_mem {c z : ℂ} (h : z ∈ Kc c) : FinOrb.Gr c z = 0 := by
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : ℂ) (2 + ‖c‖)).exists_bound_of_continuousOn (Delay.Gr_continuous c).continuousOn
  have h1 : ∀ j : ℕ, ‖FinOrb.Gr c z‖ ≤ B * (1 / 2) ^ j := fun j => by
    have h2 := hB ((f c)^[j] z) (by rw [mem_closedBall_zero_iff]; exact Kc_norm_le (Kc_iter h j))
    rw [FinOrb.Gr_iter, norm_mul, norm_pow, Real.norm_ofNat] at h2
    rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]; exact h2
  have h3 : Tendsto (fun j : ℕ => B * (1 / 2 : ℝ) ^ j) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_mul B
  exact norm_le_zero_iff.1 (ge_of_tendsto' h3 h1)

/-- **The field `touch` of `Delay.Sat`** (NEW there), from accepted facts: at the center the closed basins `D_0` and `D_{n₋}` meet, at the vertex. -/
theorem touch (hB : BasinFact) (hP : ParabolicFact) {ψ V : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψ1 : AnalyticAt ℂ ψ 1)
    (hcyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = k * nm ∧ m (k * nm) (ψ μ) z = μ) (hV : Branch ψ nm (ball 0 1) V)
    (hVl : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)) :
    ∃ i, 0 < i ∧ i < k * nm ∧ (closure (Delay.basin (ψ 0) 0) ∩ closure (Delay.basin (ψ 0) i)).Nonempty := by
  have hn : 0 < k * nm := by positivity
  have hnk : nm < k * nm := by nlinarith
  obtain ⟨Φ, hΦ⟩ := lemma_5_1a hB hn hψ.continuousOn hcyc
  obtain ⟨y, j, -, hy⟩ := lemma_5_2a hP hnm hk hξ hψ hψ1 (fun μ hμ => (hΦ μ hμ).1) hV hVl
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := NB.zmem
  obtain ⟨C, -, -, hC, -⟩ := hΦ 0 h0
  obtain ⟨-, hl, he, -⟩ := hy 0 h0
  -- the critical point is the center of `D_0`
  have hc0 : Φ 0 0 0 = 0 := by
    obtain ⟨p, hp, hp0⟩ := C.zero
    have h1 := (C.nb hn (by simp)).crit hn (by simp) hp hp0
    have h2 : p = 0 := by unfold Crit at h1; simpa using h1
    rw [h2] at hp0; exact hp0
  have hsub : ∀ i < k * nm, Φ 0 i '' ball 0 1 ⊆ Delay.basin (ψ 0) i := fun i hi => by
    have h1 := (C.cb hn (by simp) hi).sub_Kc hn (by simp)
    refine ((convex_ball (0 : ℂ) 1).isPreconnected.image _ (C.diff i hi).continuousOn).subset_connectedComponentIn ⟨0, h0, ?_⟩
      (h1.trans (interior_mono fun z hz => Gr_of_mem hz))
    rw [(hC i hi).1, hc0]
  refine ⟨nm, hnm, hnk, y 0, closure_mono (hsub 0 hn) ?_, closure_mono (hsub nm hnk) ?_⟩
  · exact frontier_subset_closure (hl 0 hn).2
  · have h1 := frontier_subset_closure (hl nm hnk).2
    rwa [(he nm 0).2 (by simp [Nat.ModEq])] at h1

end MLC.AMap
