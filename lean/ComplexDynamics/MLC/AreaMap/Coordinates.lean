/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Vertex

@[expose] public section

/-! # AreaMap, Coordinates

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 11. Lemma 5.1(a): the coordinates of all the basins -/

lemma Bl_surj {μ u : ℂ} (hμ : ‖μ‖ < 1) (hu : u ∈ ball (0 : ℂ) 1) : ∃ b ∈ ball (0 : ℂ) 1, Bl μ b = u := by
  have hs := one_sub_ne hμ
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq ((μ * (1 - conj μ) - u * (conj μ * (1 - μ))) ^ 2 + 4 * (1 - μ) * (u * (1 - conj μ))) two_pos
  set b := (-(μ * (1 - conj μ) - u * (conj μ * (1 - μ))) + w) / (2 * (1 - μ)) with hb
  have h1 : (1 - μ) * b ^ 2 + (μ * (1 - conj μ) - u * (conj μ * (1 - μ))) * b - u * (1 - conj μ) = 0 := by
    rw [hb]; field_simp; linear_combination hw
  have hN : b * ((1 - μ) * b + μ * (1 - conj μ)) = u * ((1 - conj μ) + conj μ * (1 - μ) * b) := by linear_combination h1
  have hun : ‖u‖ < 1 := by simpa using hu
  have hb1 : ‖b‖ < 1 := by
    by_contra! hge
    have h2 := Bl_norm_id μ b
    have h3 : ‖(1 - conj μ) + conj μ * (1 - μ) * b‖ ≤ ‖(1 - μ) * b + μ * (1 - conj μ)‖ := by
      refine le_of_sq_le_sq ?_ (norm_nonneg _)
      have := one_sub_pos hμ
      have h4 : ‖1 - μ‖ ^ 2 * (1 - ‖μ‖ ^ 2) * (1 - ‖b‖ ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (by nlinarith)
      linarith
    have h5 := congrArg norm hN
    rw [norm_mul, norm_mul] at h5
    by_cases h0 : ‖(1 - μ) * b + μ * (1 - conj μ)‖ = 0
    · have h6 := norm_eq_zero.1 h0
      have h7 : ‖(1 - conj μ) + conj μ * (1 - μ) * b‖ = 0 := le_antisymm (h3.trans h0.le) (norm_nonneg _)
      have h8 := norm_eq_zero.1 h7
      have h9 : (1 - conj μ) * (1 - μ * conj μ) = 0 := by linear_combination h8 - conj μ * h6
      rcases mul_eq_zero.1 h9 with h | h
      · exact one_sub_conj_ne hμ h
      · rw [mul_conj, normSq_eq_norm_sq, ← ofReal_one, ← ofReal_sub] at h
        exact (one_sub_pos hμ).ne' (ofReal_eq_zero.1 h)
    · have h6 : 0 < ‖(1 - μ) * b + μ * (1 - conj μ)‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm h0)
      nlinarith [norm_nonneg u, norm_nonneg ((1 - conj μ) + conj μ * (1 - μ) * b)]
  exact ⟨b, by simpa using hb1, by rw [Bl, hN, mul_div_cancel_right₀ _ (Bl_den_ne hμ hb1.le)]⟩

/-- `B` has degree two. -/
lemma Bl_two {μ b b' b'' : ℂ} (hμ : ‖μ‖ < 1) (hb : b ∈ ball (0 : ℂ) 1) (hb' : b' ∈ ball (0 : ℂ) 1) (hb'' : b'' ∈ ball (0 : ℂ) 1)
    (h1 : Bl μ b' = Bl μ b) (h2 : Bl μ b'' = Bl μ b) (h3 : b = b'' → Crit μ b) : b' = b ∨ b' = b'' := by
  rw [mem_ball_zero_iff] at hb hb' hb''
  have hs := one_sub_ne hμ
  have d := Bl_den_ne hμ hb.le
  have d' := Bl_den_ne hμ hb'.le
  have d'' := Bl_den_ne hμ hb''.le
  set u := Bl μ b
  have e : b * ((1 - μ) * b + μ * (1 - conj μ)) = u * ((1 - conj μ) + conj μ * (1 - μ) * b) := (div_eq_iff d).1 rfl
  have e' : b' * ((1 - μ) * b' + μ * (1 - conj μ)) = u * ((1 - conj μ) + conj μ * (1 - μ) * b') := (div_eq_iff d').1 h1
  have e'' : b'' * ((1 - μ) * b'' + μ * (1 - conj μ)) = u * ((1 - conj μ) + conj μ * (1 - μ) * b'') := (div_eq_iff d'').1 h2
  by_contra! hcon
  have a1 : (1 - μ) * (b' + b) + (μ * (1 - conj μ) - u * (conj μ * (1 - μ))) = 0 :=
    mul_left_cancel₀ (sub_ne_zero.2 hcon.1) (by linear_combination e' - e)
  by_cases hbb : b = b''
  · have hc := h3 hbb
    unfold Crit at hc
    have a2 : (2 * (1 - μ) * b + (μ * (1 - conj μ) - u * (conj μ * (1 - μ)))) * ((1 - conj μ) + conj μ * (1 - μ) * b) = 0 := by
      linear_combination hc + (conj μ * (1 - μ)) * e
    have a3 := (mul_eq_zero.1 a2).resolve_right d
    have a4 : (1 - μ) * (b' - b) = 0 := by linear_combination a1 - a3
    exact hcon.1 (sub_eq_zero.1 ((mul_eq_zero.1 a4).resolve_left hs))
  · have a2 : (1 - μ) * (b'' + b) + (μ * (1 - conj μ) - u * (conj μ * (1 - μ))) = 0 :=
      mul_left_cancel₀ (sub_ne_zero.2 (Ne.symm hbb)) (by linear_combination e'' - e)
    have a4 : (1 - μ) * (b' - b'') = 0 := by linear_combination a1 - a2
    exact hcon.2 (sub_eq_zero.1 ((mul_eq_zero.1 a4).resolve_left hs))

lemma continuous_iter (c : ℂ) (n : ℕ) : Continuous (f c)^[n] := Continuous.iterate (by unfold f; fun_prop) n

lemma f_neg (c z : ℂ) : f c (-z) = f c z := by simp [f]

lemma iter_neg {n : ℕ} (hn : 0 < n) (c z : ℂ) : (f c)^[n] (-z) = (f c)^[n] z := by
  obtain ⟨p, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  rw [iterate_succ_apply, iterate_succ_apply, f_neg]

/-- An open set that a connected set meets, but whose boundary it does not meet, contains it. -/
lemma sub_of_frontier {C U : Set ℂ} (hC : IsPreconnected C) (hU : IsOpen U) (h : (C ∩ U).Nonempty) (hf : ∀ x ∈ C, x ∉ frontier U) : C ⊆ U := by
  refine hC.subset_of_closure_inter_subset hU h ?_
  rintro x ⟨hx1, hx2⟩
  by_contra hx3
  exact hf x hx2 (by rw [hU.frontier_eq]; exact ⟨hx1, hx3⟩)

namespace NB
variable {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ}

/-- The basin of the critical point is symmetric. -/
lemma symm (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {z : ℂ} (hz : z ∈ φ '' ball 0 1) : -z ∈ φ '' ball 0 1 := by
  have ho := h.isOpen_image
  have h1 : (fun z => -z) '' (φ '' ball 0 1) ⊆ φ '' ball 0 1 := by
    refine sub_of_frontier (((convex_ball (0 : ℂ) 1).isPreconnected.image φ h.diff.continuousOn).image _ (by fun_prop)) ho ?_ ?_
    · obtain ⟨p, hp, hp0⟩ := h.zero
      exact ⟨0, ⟨0, ⟨p, hp, hp0⟩, by simp⟩, ⟨p, hp, hp0⟩⟩
    · rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩ hf
      have h2 := h.frontier_map hμ hf
      simp only at h2
      rw [iter_neg hn, h.eqn b hb, ho.frontier_eq] at h2
      exact h2.2 ⟨_, Bl_mem hμ hb, rfl⟩
  exact h1 ⟨z, hz, rfl⟩

/-- `B(b) = B(b')` only if `f` identifies the points `b`, `b'` of `D_0`. -/
lemma f_eq_of_Bl (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {b b' : ℂ} (hb : b ∈ ball (0 : ℂ) 1) (hb' : b' ∈ ball (0 : ℂ) 1)
    (he : Bl μ b' = Bl μ b) : f c (φ b') = f c (φ b) := by
  obtain ⟨b'', hb'', h1⟩ := h.symm hn hμ ⟨b, hb, rfl⟩
  have h2 : Bl μ b'' = Bl μ b := h.inj (Bl_mem hμ hb'') (Bl_mem hμ hb) (by rw [← h.eqn _ hb'', h1, iter_neg hn, h.eqn _ hb])
  rcases Bl_two hμ hb hb' hb'' he h2 (fun e => h.crit hn hμ hb (by
    rw [← e] at h1; exact CharZero.eq_neg_self_iff.1 h1)) with e | e
  · rw [e]
  · rw [e, h1, f_neg]

/-- `f^{n-1}` is injective on `D_1 = f(D_0)`. -/
lemma injOn_D1 (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : InjOn (f c)^[n - 1] (f c '' (φ '' ball 0 1)) := by
  rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩ _ ⟨_, ⟨b', hb', rfl⟩, rfl⟩ e
  rw [← iterate_succ_apply, ← iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel hn, h.eqn _ hb, h.eqn _ hb'] at e
  exact h.f_eq_of_Bl hn hμ hb' hb (h.inj (Bl_mem hμ hb) (Bl_mem hμ hb') e)

lemma isOpen_D1 (h : NB c n μ φ) : IsOpen (f c '' (φ '' ball 0 1)) := by
  have hd : AnalyticOnNhd ℂ (f c) univ := fun z _ => (by unfold f; fun_prop : Differentiable ℂ (f c)).analyticAt z
  rcases hd.is_constant_or_isOpen isPreconnected_univ with ⟨w, hw⟩ | h1
  · have h2 := hw 0 (mem_univ _)
    have h3 := hw 1 (mem_univ _)
    rw [← h2] at h3; simp [f] at h3
  · exact h1 _ (subset_univ _) h.isOpen_image

/-- the coordinate of `D_1`, `b_1 ∘ f = B ∘ b_0` -/
noncomputable def coord1 (c : ℂ) (n : ℕ) (φ : ℂ → ℂ) (u : ℂ) : ℂ := invFunOn (f c)^[n - 1] (f c '' (φ '' ball 0 1)) (φ u)

lemma coord1_eq (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) :
    coord1 c n φ (Bl μ b) = f c (φ b) := by
  have h1 : f c (φ b) ∈ f c '' (φ '' ball 0 1) := ⟨_, ⟨b, hb, rfl⟩, rfl⟩
  have h2 : (f c)^[n - 1] (f c (φ b)) = φ (Bl μ b) := by
    rw [← iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel hn, h.eqn _ hb]
  rw [coord1, ← h2]
  exact (h.injOn_D1 hn hμ).leftInvOn_invFunOn h1

lemma coord1_iter (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {u : ℂ} (hu : u ∈ ball (0 : ℂ) 1) :
    (f c)^[n - 1] (coord1 c n φ u) = φ u := by
  obtain ⟨b, hb, rfl⟩ := Bl_surj hμ hu
  rw [h.coord1_eq hn hμ hb, ← iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel hn, h.eqn _ hb]

lemma coord1_diff (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : DifferentiableOn ℂ (coord1 c n φ) (ball 0 1) := fun u hu => by
  have hd : DifferentiableOn ℂ (f c)^[n - 1] (f c '' (φ '' ball 0 1)) := fun z _ =>
    (hasDerivAt_iter (n - 1) c z).differentiableAt.differentiableWithinAt
  obtain ⟨b, hb, rfl⟩ := Bl_surj hμ hu
  have h1 : f c (φ b) ∈ f c '' (φ '' ball 0 1) := ⟨_, ⟨b, hb, rfl⟩, rfl⟩
  have h2 : (f c)^[n - 1] (f c (φ b)) = φ (Bl μ b) := by
    rw [← iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel hn, h.eqn _ hb]
  have h3 := Chart.hasDerivAt_invFunOn h.isOpen_D1 hd (h.injOn_D1 hn hμ) h1
    (Koebe.deriv_ne_zero_of_injOn h.isOpen_D1 hd (h.injOn_D1 hn hμ) h1)
  rw [h2] at h3
  exact (h3.comp _ (h.da hu).hasDerivAt).differentiableAt.differentiableWithinAt

end NB

/-- **The conclusion of Lemma 5.1(a)** of [Jas26b], with `Φ i = b_i⁻¹`, `0 ≤ i < n`, and `B = Bl μ`: `b_{i+1} ∘ f = b_i` for `i ≠ 0` and
`b_1 ∘ f = B ∘ b_0`, the indices modulo `n`; the images `D_i` are disjoint and `0 ∈ D_0`. -/
structure Coords (c : ℂ) (n : ℕ) (μ : ℂ) (Φ : ℕ → ℂ → ℂ) : Prop where
  diff : ∀ i < n, DifferentiableOn ℂ (Φ i) (ball 0 1)
  inj : ∀ i < n, InjOn (Φ i) (ball 0 1)
  zero : ∃ p ∈ ball (0 : ℂ) 1, Φ 0 p = 0
  step0 : ∀ b ∈ ball (0 : ℂ) 1, f c (Φ 0 b) = Φ (1 % n) (Bl μ b)
  step : ∀ i, 0 < i → i < n → ∀ b ∈ ball (0 : ℂ) 1, f c (Φ i b) = Φ ((i + 1) % n) b
  disj : ∀ i < n, ∀ j < n, i ≠ j → Disjoint (Φ i '' ball 0 1) (Φ j '' ball 0 1)

/-- **Lemma 5.1(a)**, existence for all basins, from the coordinate of `D_0`. -/
theorem NB.coords {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ} (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) :
    ∃ Φ, Coords c n μ Φ ∧ Φ 0 = φ := by
  set Φ : ℕ → ℂ → ℂ := fun i => if i = 0 then φ else fun u => (f c)^[i - 1] (NB.coord1 c n φ u)
  have h0 : Φ 0 = φ := by simp [Φ]
  have hi : ∀ i, 0 < i → ∀ u, Φ i u = (f c)^[i - 1] (NB.coord1 c n φ u) := fun i hi u => by simp [Φ, hi.ne']
  -- `Φ i ∘ B = f^i ∘ φ`
  have key : ∀ i, 0 < i → ∀ b ∈ ball (0 : ℂ) 1, Φ i (Bl μ b) = (f c)^[i] (φ b) := fun i hi0 b hb => by
    rw [hi i hi0, h.coord1_eq hn hμ hb, ← iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel hi0]
  have hlast : ∀ i, 0 < i → i ≤ n → ∀ u ∈ ball (0 : ℂ) 1, (f c)^[n - i] (Φ i u) = φ u := fun i hi0 hin u hu => by
    rw [hi i hi0, ← iterate_add_apply, show n - i + (i - 1) = n - 1 by omega, h.coord1_iter hn hμ hu]
  have hdis : ∀ i j, i < j → j < n → ∀ u ∈ ball (0 : ℂ) 1, ∀ v ∈ ball (0 : ℂ) 1, Φ i u ≠ Φ j v := fun i j hij hj u hu v hv e => by
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · obtain ⟨b, hb, rfl⟩ := Bl_surj hμ hv
      rw [h0, key j hij b hb] at e
      exact h.disj j hij hj b hb (e ▸ ⟨u, hu, rfl⟩)
    · obtain ⟨b, hb, rfl⟩ := Bl_surj hμ hu
      have e1 := congrArg (f c)^[n - j] e
      rw [hlast j (by omega) hj.le v hv, key i hi0 b hb, ← iterate_add_apply] at e1
      exact h.disj (n - j + i) (by omega) (by omega) b hb (e1 ▸ ⟨v, hv, rfl⟩)
  refine ⟨Φ, ⟨fun i hin => ?_, fun i hin => ?_, by rw [h0]; exact h.zero, fun b hb => ?_, fun i hi0 hin b hb => ?_, fun i hin j hjn hij => ?_⟩, h0⟩
  · rcases Nat.eq_zero_or_pos i with rfl | hi0
    · rw [h0]; exact h.diff
    · refine DifferentiableOn.congr (f := fun u => (f c)^[i - 1] (NB.coord1 c n φ u)) (fun u hu => ?_) fun u _ => hi i hi0 u
      exact (hasDerivAt_iter (i - 1) c _).differentiableAt.comp_differentiableWithinAt u (h.coord1_diff hn hμ u hu)
  · rcases Nat.eq_zero_or_pos i with rfl | hi0
    · rw [h0]; exact h.inj
    · intro u hu v hv e
      have := congrArg (f c)^[n - i] e
      rw [hlast i hi0 hin.le u hu, hlast i hi0 hin.le v hv] at this
      exact h.inj hu hv this
  · rcases Nat.lt_or_ge 1 n with h1 | h1
    · rw [h0, Nat.mod_eq_of_lt h1, key 1 one_pos b hb]; rfl
    · obtain rfl : n = 1 := by omega
      rw [Nat.mod_self, h0, ← h.eqn b hb]; rfl
  · rw [hi i hi0, ← iterate_succ_apply' (f c), Nat.succ_eq_add_one, Nat.sub_add_cancel hi0]
    rcases Nat.lt_or_ge (i + 1) n with h1 | h1
    · rw [Nat.mod_eq_of_lt h1, hi (i + 1) (by omega), Nat.add_sub_cancel]
    · obtain rfl : n = i + 1 := by omega
      rw [Nat.mod_self, h0, ← h.coord1_iter hn hμ hb, Nat.add_sub_cancel]
  · rw [Set.disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, e⟩
    rcases Nat.lt_or_gt_of_ne hij with h1 | h1
    · exact hdis i j h1 hjn u hu v hv e.symm
    · exact hdis j i h1 hin v hv u hu e

namespace Coords
variable {c μ : ℂ} {n : ℕ} {Φ : ℕ → ℂ → ℂ}

/-- `Φ i ∘ B = f^i ∘ Φ 0` -/
lemma iter0 (h : Coords c n μ Φ) (hμ : ‖μ‖ < 1) {i : ℕ} (hi : 0 < i) (hin : i ≤ n) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) :
    (f c)^[i] (Φ 0 b) = Φ (i % n) (Bl μ b) := by
  induction i with
  | zero => omega
  | succ i ih =>
    rcases Nat.eq_zero_or_pos i with rfl | h0
    · exact h.step0 b hb
    · rw [iterate_succ_apply', ih h0 (by omega), Nat.mod_eq_of_lt (by omega : i < n), h.step i h0 (by omega) _ (Bl_mem hμ hb)]

/-- `Φ i` for `i ≠ 0` is an inverse branch of `f^{n-i}` -/
lemma iter_up (h : Coords c n μ Φ) {i j : ℕ} (hi : 0 < i) (hin : i + j ≤ n) (hin' : i < n) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) :
    (f c)^[j] (Φ i b) = Φ ((i + j) % n) b := by
  induction j with
  | zero => rw [add_zero, Nat.mod_eq_of_lt hin']; rfl
  | succ j ih => rw [iterate_succ_apply', ih (by omega), Nat.mod_eq_of_lt (by omega : i + j < n), h.step _ (by omega) (by omega) _ hb]; rfl

/-- `b_i ∘ F = B ∘ b_i` for all `i`. -/
lemma cb (h : Coords c n μ Φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {i : ℕ} (hi : i < n) : CB c n μ (Φ i) := by
  refine ⟨h.diff i hi, h.inj i hi, fun b hb => ?_⟩
  rcases Nat.eq_zero_or_pos i with rfl | h0
  · rw [h.iter0 hμ hn le_rfl hb, Nat.mod_self]
  · have e : (f c)^[n] (Φ i b) = (f c)^[i] ((f c)^[n - i] (Φ i b)) := by rw [← iterate_add_apply]; congr 2; omega
    rw [e, h.iter_up h0 (by omega) hi hb, show i + (n - i) = n by omega, Nat.mod_self, h.iter0 hμ h0 hi.le hb, Nat.mod_eq_of_lt hi]

lemma nb (h : Coords c n μ Φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : NB c n μ (Φ 0) := by
  refine ⟨h.cb hn hμ hn, h.zero, fun j hj hjn b hb hm => ?_⟩
  rw [h.iter0 hμ hj hjn.le hb, Nat.mod_eq_of_lt hjn] at hm
  exact Set.disjoint_left.1 (h.disj j hjn 0 hn hj.ne') ⟨_, Bl_mem hμ hb, rfl⟩ hm

/-- **Lemma 5.1(a)**, uniqueness for all basins. -/
theorem unique (h : Coords c n μ Φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {Φ' : ℕ → ℂ → ℂ} (h' : Coords c n μ Φ') :
    ∀ i < n, EqOn (Φ' i) (Φ i) (ball 0 1) := fun i hi u hu => by
  have h0 := (h.nb hn hμ).unique hn hμ (h'.nb hn hμ)
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · exact h0 hu
  · obtain ⟨b, hb, rfl⟩ := Bl_surj hμ hu
    have h1 := h.iter0 hμ hi0 hi.le hb
    have h2 := h'.iter0 hμ hi0 hi.le hb
    rw [Nat.mod_eq_of_lt hi] at h1 h2
    rw [← h1, ← h2, h0 hb]

/-- the centers: `Φ i 0 = w_i = f^i(w_0)` -/
lemma center (h : Coords c n μ Φ) (hμ : ‖μ‖ < 1) {i : ℕ} (hi : i < n) : Φ i 0 = (f c)^[i] (Φ 0 0) := by
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · rfl
  · rw [h.iter0 hμ hi0 hi.le NB.zmem, Bl_zero, Nat.mod_eq_of_lt hi]

end Coords

/-- The filled Julia set. -/
def Kc (c : ℂ) : Set ℂ := {z | Bornology.IsBounded (range fun j : ℕ => (f c)^[j] z)}

lemma Kc_norm_le {c z : ℂ} (h : z ∈ Kc c) : ‖z‖ ≤ 2 + ‖c‖ := by
  obtain ⟨R, hR⟩ := Bornology.IsBounded.exists_norm_le (show Bornology.IsBounded (range fun j : ℕ => (f c)^[j] z) from h)
  exact isBounded_of_iter one_pos (R := R) fun j => hR _ ⟨j, by simp⟩

lemma Kc_iter {c z : ℂ} (h : z ∈ Kc c) (j : ℕ) : (f c)^[j] z ∈ Kc c := by
  refine Bornology.IsBounded.subset (show Bornology.IsBounded (range fun j : ℕ => (f c)^[j] z) from h) ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨i + j, by simp only; rw [iterate_add_apply]⟩

namespace CB
variable {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ}

lemma sub_Kc (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : φ '' ball 0 1 ⊆ interior (Kc c) := by
  refine interior_maximal ?_ h.isOpen_image
  rintro _ ⟨b, hb, rfl⟩
  -- the orbit is bounded: split it modulo `n`
  have h1 : ∀ i, ∃ R, ∀ q, ‖(f c)^[i + n * q] (φ b)‖ ≤ R := fun i => by
    have := ((continuous_iter c i).tendsto _).comp (h.tendsto_iter hμ hb)
    obtain ⟨R, hR⟩ := this.norm.bddAbove_range
    exact ⟨R, fun q => by rw [iterate_add_apply, iterate_mul]; exact hR ⟨q, rfl⟩⟩
  choose R hR using h1
  change Bornology.IsBounded (range fun j : ℕ => (f c)^[j] (φ b))
  refine isBounded_iff_forall_norm_le.2 ⟨∑ i ∈ Finset.range n, |R i|, ?_⟩
  rintro _ ⟨j, rfl⟩
  have h2 := hR (j % n) (j / n)
  rw [Nat.mod_add_div] at h2
  exact (h2.trans (le_abs_self _)).trans (Finset.single_le_sum (f := fun i => |R i|) (fun i _ => abs_nonneg _) (Finset.mem_range.2 (Nat.mod_lt _ hn)))

/-- The boundary of a basin does not meet the interior of `K_c`. -/
lemma frontier_not (h : CB c n μ φ) (hμ : ‖μ‖ < 1) {p : ℂ} (hp : p ∈ frontier (φ '' ball 0 1)) : p ∉ interior (Kc c) := by
  intro hpi
  obtain ⟨r, hr, hrs⟩ := Metric.isOpen_iff.1 isOpen_interior p hpi
  have hB := Lin.equiLipschitz_at (f := fun j => ((f c)^[n])^[j]) (x := p) (B := 2 + ‖c‖) hr (Eventually.of_forall fun j =>
    ⟨fun z _ => by rw [← iterate_mul]; exact (hasDerivAt_iter _ c z).differentiableAt.differentiableWithinAt,
      fun z hz => by rw [← iterate_mul]; exact Kc_norm_le (Kc_iter (interior_subset (hrs hz)) _)⟩)
  have h2 : ∀ j, ((f c)^[n])^[j] p ∈ frontier (φ '' ball 0 1) := by
    intro j
    induction j with
    | zero => exact hp
    | succ j ih => rw [iterate_succ_apply']; exact h.frontier_map hμ ih
  have hcl : φ 0 ∈ closure (frontier (φ '' ball 0 1)) := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    set L := (2 * (2 + ‖c‖) + 1) / r
    have hL : 0 < L := by positivity
    have hε' : 0 < min r (ε / (2 * L)) := by positivity
    obtain ⟨x, hx1, hx2⟩ := Metric.mem_closure_iff.1 (frontier_subset_closure hp) _ hε'
    obtain ⟨b, hb, rfl⟩ := hx1
    have h3 := (Metric.tendsto_nhds.1 (h.tendsto_iter hμ hb)) (ε / 2) (by positivity)
    obtain ⟨j, h4, h5⟩ := (hB.and h3).exists
    refine ⟨_, h2 j, ?_⟩
    have h6 := h4 (φ b) (by rw [mem_ball, dist_comm]; exact hx2.trans_le (min_le_left _ _))
    have h7 : L * dist (φ b) p ≤ ε / 2 := by
      rw [dist_comm (φ b)]
      have := hx2.le.trans (min_le_right _ _)
      calc _ ≤ L * (ε / (2 * L)) := by gcongr
        _ = ε / 2 := by field_simp
    have h8 := dist_triangle (φ 0) (((f c)^[n])^[j] (φ b)) (((f c)^[n])^[j] p)
    rw [dist_comm (φ 0) (((f c)^[n])^[j] (φ b))] at h8
    linarith
  rw [isClosed_frontier.closure_eq, h.isOpen_image.frontier_eq] at hcl
  exact hcl.2 ⟨0, NB.zmem, rfl⟩

/-- **The image of the coordinate is the immediate basin**: the component of the interior of `K_c`. -/
theorem image_eq (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : φ '' ball 0 1 = connectedComponentIn (interior (Kc c)) (φ 0) := by
  have h0 : φ 0 ∈ φ '' ball 0 1 := ⟨0, NB.zmem, rfl⟩
  refine Subset.antisymm (((convex_ball (0 : ℂ) 1).isPreconnected.image φ h.diff.continuousOn).subset_connectedComponentIn h0
    (h.sub_Kc hn hμ)) ?_
  refine sub_of_frontier isPreconnected_connectedComponentIn h.isOpen_image ⟨φ 0, mem_connectedComponentIn (h.sub_Kc hn hμ h0), h0⟩
    fun x hx hf => h.frontier_not hμ hf (connectedComponentIn_subset _ _ hx)

end CB

/-- **[Jas26b, Lemma 5.1(a)]** for all parameters of a component `H = ψ(𝔻)` with attracting cycle of period `n` and multiplier `μ`:
the coordinates exist, they are unique, and the images are the immediate basins of the points of the cycle. (The Blaschke product is unique by
`Bl_eq`, its derivative (5.1) at `1` is `hasDerivAt_Bl_one`, and the critical point is `Vertex.Basin.crit`.) -/
theorem lemma_5_1a (hB : BasinFact) {ψ : ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : ContinuousOn ψ (ball 0 1))
    (hcyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = n ∧ m n (ψ μ) z = μ) :
    ∃ Φ : ℂ → ℕ → ℂ → ℂ, ∀ μ ∈ ball (0 : ℂ) 1, Coords (ψ μ) n μ (Φ μ) ∧ minimalPeriod (f (ψ μ)) (Φ μ 0 0) = n ∧ m n (ψ μ) (Φ μ 0 0) = μ ∧
      (∀ i < n, Φ μ i 0 = (f (ψ μ))^[i] (Φ μ 0 0) ∧
        Φ μ i '' ball 0 1 = connectedComponentIn (interior (Kc (ψ μ))) (Φ μ i 0)) ∧
      ∀ Φ', Coords (ψ μ) n μ Φ' → ∀ i < n, EqOn (Φ' i) (Φ μ i) (ball 0 1) := by
  obtain ⟨φ, h⟩ := exists_NB hB hn hψ hcyc
  have h1 : ∀ μ, ∃ Φ, μ ∈ ball (0 : ℂ) 1 → Coords (ψ μ) n μ Φ := fun μ => by
    by_cases hμ : μ ∈ ball (0 : ℂ) 1
    · obtain ⟨Φ, h2, -⟩ := (h μ hμ).coords hn (by simpa using hμ)
      exact ⟨Φ, fun _ => h2⟩
    · exact ⟨0, fun h' => absurd h' hμ⟩
  choose Φ hΦ using h1
  refine ⟨Φ, fun μ hμ => ?_⟩
  have hμn : ‖μ‖ < 1 := by simpa using hμ
  have H := hΦ μ hμ
  exact ⟨H, (H.nb hn hμn).period hn, (H.nb hn hμn).mult hμn, fun i hi => ⟨H.center hμn hi, (H.cb hn hμn hi).image_eq hn hμn⟩,
    fun Φ' h' => H.unique hn hμn h'⟩

end MLC.AMap
