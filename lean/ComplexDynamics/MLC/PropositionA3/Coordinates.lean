/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Local

@[expose] public section

/-! # PropositionA3, Coordinates

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section coord

/-- Along an ultrafilter every family of sets that contain `0` converges locally. -/
theorem ultra_locConv {ι : Type*} {𝒰 : Ultrafilter ι} (A : ι → Set ℂ) :
    ∃ S : Set ℂ, IsClosed S ∧ LocConv (𝒰 : Filter ι) A S := by
  set S : Set ℂ := {x | ∀ ε > 0, ∀ᶠ n in 𝒰, ∃ y ∈ A n, ‖y - x‖ ≤ ε} with hSdef
  have hcl : IsClosed S := by
    refine isClosed_of_closure_subset fun x hx ε hε => ?_
    obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.1 hx (ε / 2) (by positivity)
    filter_upwards [hy (ε / 2) (by positivity)] with n ⟨z, hz, hzy⟩
    refine ⟨z, hz, ?_⟩
    have := norm_sub_le_norm_sub_add_norm_sub z y x
    rw [dist_comm, dist_eq_norm] at hxy; linarith
  refine ⟨S, hcl, fun R ε hε => Filter.Eventually.and ?_ ?_⟩
  · by_contra hcon
    have hcon' := Ultrafilter.eventually_not.2 hcon
    have h1 : ∀ᶠ n in 𝒰, ∃ x, x ∈ A n ∧ ‖x‖ ≤ R ∧ ∀ y ∈ S, ε < ‖x - y‖ := hcon'.mono fun n hn => by
      push Not at hn; exact hn
    classical
    set x : ι → ℂ := fun n => if h : ∃ x, x ∈ A n ∧ ‖x‖ ≤ R ∧ ∀ y ∈ S, ε < ‖x - y‖ then h.choose else 0
    have hx : ∀ᶠ n in 𝒰, x n ∈ A n ∧ ‖x n‖ ≤ R ∧ ∀ y ∈ S, ε < ‖x n - y‖ := h1.mono fun n hn => by
      simp only [x, dite_eq_left hn]; exact hn.choose_spec
    obtain ⟨a, ha, -⟩ := exists_lim (hx.mono fun n hn => hn.2.1)
    have haS : a ∈ S := fun ε' hε' => by
      filter_upwards [hx, Metric.tendsto_nhds.1 ha ε' hε'] with n h2 h3
      rw [dist_eq_norm] at h3
      exact ⟨x n, h2.1, h3.le⟩
    obtain ⟨n, h2, h3⟩ := (hx.and (Metric.tendsto_nhds.1 ha ε hε)).exists
    rw [dist_eq_norm] at h3
    exact absurd h3 (not_lt.2 (h2.2.2 a haS).le)
  · have hc : IsCompact (S ∩ closedBall 0 R) := (isCompact_closedBall _ _).inter_left hcl
    obtain ⟨t, ht, hcov⟩ := hc.elim_nhds_subcover (fun x => ball x (ε / 2)) fun x _ => ball_mem_nhds x (by positivity)
    have h1 : ∀ᶠ n in 𝒰, ∀ y ∈ t, ∃ x ∈ A n, ‖x - y‖ ≤ ε / 2 :=
      (Filter.eventually_all_finset t).2 fun y hy => (ht y hy).1 (ε / 2) (by positivity)
    filter_upwards [h1] with n hn y hy hyR
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.1 (hcov ⟨hy, by simpa using hyR⟩)
    obtain ⟨x, hx, hxz⟩ := hn z hz
    refine ⟨x, hx, ?_⟩
    rw [mem_ball, dist_comm, dist_eq_norm] at hyz
    have := norm_sub_le_norm_sub_add_norm_sub x z y
    linarith

/-- limits of separated sets are separated -/
lemma LocConv.sep {ι : Type*} {l : Filter ι} [l.NeBot] {A : ι → Set ℂ} {S : Set ℂ} (h : LocConv l A S) {σ : ℝ}
    (hs : ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≠ y → σ ≤ ‖x - y‖) : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → σ ≤ ‖x - y‖ := by
  intro x hx y hy hxy
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hd : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy)
  set η := min (ε / 2) (‖x - y‖ / 3)
  have hη : 0 < η := by positivity
  obtain ⟨n, hn⟩ := (h (max ‖x‖ ‖y‖) η hη).exists
  obtain ⟨x', hx', h1⟩ := hn.2 x hx (le_max_left _ _)
  obtain ⟨y', hy', h2⟩ := hn.2 y hy (le_max_right _ _)
  have h3 : ‖x' - y'‖ ≤ ‖x' - x‖ + ‖x - y‖ + ‖y' - y‖ := by
    calc _ = ‖(x' - x) + (x - y) - (y' - y)‖ := by congr 1; ring
      _ ≤ _ := (norm_sub_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
  have h4 : ‖x - y‖ ≤ ‖x' - x‖ + ‖x' - y'‖ + ‖y' - y‖ := by
    calc _ = ‖-(x' - x) + (x' - y') + (y' - y)‖ := by congr 1; ring
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (by rw [norm_neg])) le_rfl)
  have h5 : η ≤ ε / 2 := min_le_left _ _
  have h6 : η ≤ ‖x - y‖ / 3 := min_le_right _ _
  have h7 := hs n x' hx' y' hy' fun e => by subst e; rw [sub_self, norm_zero] at h4; linarith
  linarith

lemma LocConv.zero_mem {ι : Type*} {l : Filter ι} [l.NeBot] {A : ι → Set ℂ} {S : Set ℂ} (h : LocConv l A S)
    (hS : IsClosed S) (h0 : ∀ n, (0 : ℂ) ∈ A n) : (0 : ℂ) ∈ S :=
  h.mem hS (x := fun _ => 0) (Eventually.of_forall h0) tendsto_const_nhds

variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

/-- Levin's differential in an affine coordinate -/
lemma Q_pfr (β : ℂ) {lam : ℂ} (hl : lam ≠ 0) (ω x : ℂ) : ω * (B.Q (β + lam * x) * lam ^ 2) =
    pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) x := by
  rw [Quad.Cycle.Q, pfr, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h1 : β + lam * x - B.b i = lam * (x - (B.b i - β) / lam) := by field_simp; ring
  rw [h1]
  set y := x - (B.b i - β) / lam
  by_cases hy : y = 0
  · rw [hy]; simp
  · field_simp

/-- disjoint nodes have overlap one -/
lemma overlap_one {F : ℕ → ℂ → ℂ} {V : Set ℂ} {m : ℕ} (A : ℕ → Set ℂ) (hA : ∀ j, 1 ≤ j → j ≤ m → F j '' V ⊆ A j)
    (hd : ∀ i j, 1 ≤ i → i ≤ m → 1 ≤ j → j ≤ m → i ≠ j → Disjoint (A i) (A j)) (z : ℂ) :
    ∑ j ∈ Finset.Icc 1 m, (F j '' V).indicator (fun _ => (1 : ℝ)) z ≤ (1 : ℕ) := by
  by_cases h : ∃ i ∈ Finset.Icc 1 m, z ∈ F i '' V
  · obtain ⟨i, hi, hz⟩ := h
    have hi' := Finset.mem_Icc.1 hi
    rw [Finset.sum_eq_single i]
    · simp [hz]
    · intro j hj hji
      have hj' := Finset.mem_Icc.1 hj
      refine indicator_of_notMem (fun hzj => ?_) _
      exact disjoint_left.1 (hd i j hi'.1 hi'.2 hj'.1 hj'.2 (Ne.symm hji)) (hA i hi'.1 hi'.2 hz) (hA j hj'.1 hj'.2 hzj)
    · exact fun h => absurd hi h
  · push Not at h
    rw [Finset.sum_eq_zero fun j hj => indicator_of_notMem (h j hj) _]
    positivity

lemma scale_defect (ω X Y k : ℂ) : ‖ω * X * k - ω * Y‖ + ‖ω * Y‖ - ‖ω * X * k‖ = ‖ω‖ * (‖X * k - Y‖ + ‖Y‖ - ‖X * k‖) := by
  rw [mul_assoc ω, ← mul_sub, norm_mul, norm_mul, norm_mul]; ring

lemma scale_defect' (ω X Y k : ℂ) : ‖ω * Y - ω * X * k‖ + ‖ω * X * k‖ - ‖ω * Y‖ = ‖ω‖ * (‖Y - X * k‖ + ‖X * k‖ - ‖Y‖) := by
  have e : ω * Y - ω * X * k = ω * (Y - X * k) := by ring
  rw [e, norm_mul, norm_mul (ω * X), norm_mul ω X, norm_mul ω Y, norm_mul X k]; ring

/-- The mass estimate in a coordinate, for the return `K`. -/
theorem defect_ret (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hd : B.dmult = 0) {V : Set ℂ} (hV : IsOpen V) (β : ℂ) {lam : ℂ}
    (hl : lam ≠ 0) (ω : ℂ) {K : ℂ → ℂ} (hK : ∀ x, (f c)^[p] (β + lam * x) = β + lam * K x) (hinj : InjOn K V)
    (hpole : ∀ x ∈ V, β + lam * K x ∉ range B.b) {ν : ℕ}
    (hν : ∀ z, ∑ j ∈ Finset.Icc 1 p, (((f c)^[j] ∘ fun x => β + lam * x) '' V).indicator (fun _ => (1 : ℝ)) z ≤ ν) :
    ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G V ∧ ∫ x in V, G x ≤ ‖ω‖ * (ν * (2 * π * Real.log ‖B.mult‖)) ∧
      ∀ x ∈ V, ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) (K x) * deriv K x ^ 2 -
          pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) x‖ +
        ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) x‖ -
        ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) (K x) * deriv K x ^ 2‖ ≤ G x := by
  have hKe : K = fun x => ((f c)^[p] (β + lam * x) - β) / lam := funext fun x => by rw [hK]; field_simp; ring
  have dK : Differentiable ℂ K := by
    rw [hKe]
    have := (Quad.differentiable_f c).iterate p
    exact ((this.comp (by fun_prop : Differentiable ℂ fun x : ℂ => β + lam * x)).sub_const β).div_const lam
  have hF : ((f c)^[p] ∘ fun x => β + lam * x) = fun x => β + lam * K x := funext hK
  obtain ⟨G, g1, g2, g3⟩ := chain_defect B h0 h1 hd (m := p) hV (Φ := fun x => β + lam * x)
    (by fun_prop : Differentiable ℂ fun x : ℂ => β + lam * x).differentiableOn
    (by rw [hF]; exact fun x hx y hy h => hinj hx hy (mul_left_cancel₀ hl (add_left_cancel h)))
    (fun x hx => by rw [hK]; exact hpole x hx) hν
  refine ⟨fun x => ‖ω‖ * G x, g1.const_mul _, by rw [MeasureTheory.integral_const_mul]; gcongr, fun x hx => ?_⟩
  have h2 := (g3 x hx).2 0 p (Nat.zero_le _) le_rfl
  have e0 : AA B (fun x => β + lam * x) 0 x = B.Q (β + lam * x) * lam ^ 2 := by
    have : deriv (fun x : ℂ => β + lam * x) x = lam := by
      simp
    simp only [AA, Function.iterate_zero, id, Function.id_comp, this]
  have ep : AA B (fun x => β + lam * x) p x = B.Q (β + lam * K x) * lam ^ 2 * deriv K x ^ 2 := by
    have : deriv (fun x : ℂ => β + lam * K x) x = lam * deriv K x :=
      (((dK x).hasDerivAt.const_mul lam).const_add β).deriv
    simp only [AA, hF, hK, this]; ring
  rw [← Q_pfr B β hl, ← Q_pfr B β hl]
  rw [e0, ep] at h2
  rw [scale_defect]
  exact mul_le_mul_of_nonneg_left h2 (norm_nonneg _)

/-- The mass estimate in a coordinate, for a branch `K` of the inverse of the return. -/
theorem defect_inv (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hd : B.dmult = 0) {V : Set ℂ} (hV : IsOpen V) (β : ℂ) {lam : ℂ}
    (hl : lam ≠ 0) (ω : ℂ) {K : ℂ → ℂ} (dK : DifferentiableOn ℂ K V) (hK : ∀ x ∈ V, (f c)^[p] (β + lam * K x) = β + lam * x)
    (hpole : ∀ x ∈ V, β + lam * x ∉ range B.b) {ν : ℕ}
    (hν : ∀ z, ∑ j ∈ Finset.Icc 1 p, (((f c)^[j] ∘ fun x => β + lam * K x) '' V).indicator (fun _ => (1 : ℝ)) z ≤ ν) :
    ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G V ∧ ∫ x in V, G x ≤ ‖ω‖ * (ν * (2 * π * Real.log ‖B.mult‖)) ∧
      ∀ x ∈ V, ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) x -
          pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) (K x) * deriv K x ^ 2‖ +
        ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) (K x) * deriv K x ^ 2‖ -
        ‖pfr (fun i => (B.b i - β) / lam) ω (fun i => ω * (lam * B.a i)) x‖ ≤ G x := by
  obtain ⟨G, g1, g2, g3⟩ := chain_defect B h0 h1 hd (m := p) hV (Φ := fun x => β + lam * K x)
    ((dK.const_mul lam).const_add β)
    (fun x hx y hy h => by
      simp only [Function.comp_apply] at h
      rw [hK x hx, hK y hy] at h
      exact mul_left_cancel₀ hl (add_left_cancel h))
    (fun x hx => by rw [hK x hx]; exact hpole x hx) hν
  refine ⟨fun x => ‖ω‖ * G x, g1.const_mul _, by rw [MeasureTheory.integral_const_mul]; gcongr, fun x hx => ?_⟩
  have h2 := (g3 x hx).2 0 p (Nat.zero_le _) le_rfl
  have dx := dK.differentiableAt (hV.mem_nhds hx)
  have e0 : AA B (fun x => β + lam * K x) 0 x = B.Q (β + lam * K x) * lam ^ 2 * deriv K x ^ 2 := by
    have : deriv (fun x : ℂ => β + lam * K x) x = lam * deriv K x :=
      ((dx.hasDerivAt.const_mul lam).const_add β).deriv
    simp only [AA, Function.iterate_zero, id, Function.id_comp, this]; ring
  have ep : AA B (fun x => β + lam * K x) p x = B.Q (β + lam * x) * lam ^ 2 := by
    have h3 : ((f c)^[p] ∘ fun x => β + lam * K x) =ᶠ[𝓝 x] fun x => β + lam * x :=
      eventually_of_mem (hV.mem_nhds hx) hK
    have : deriv (fun x : ℂ => β + lam * x) x = lam := by
      simp
    simp only [AA, h3.deriv_eq, hK x hx, this]
  rw [← Q_pfr B β hl, ← Q_pfr B β hl]
  rw [e0, ep] at h2
  rw [scale_defect']
  exact mul_le_mul_of_nonneg_left h2 (norm_nonneg _)

/-- two holomorphic branches of the inverse of `P^k` on a disk that agree at the center are equal -/
lemma branch_eq {k : ℕ} {z₀ : ℂ} {r : ℝ} {J₁ J₂ : ℂ → ℂ} (d1 : DifferentiableOn ℂ J₁ (ball z₀ r))
    (d2 : DifferentiableOn ℂ J₂ (ball z₀ r)) (h1 : ∀ z ∈ ball z₀ r, (f c)^[k] (J₁ z) = z)
    (h2 : ∀ z ∈ ball z₀ r, (f c)^[k] (J₂ z) = z) (h : J₁ z₀ = J₂ z₀) : EqOn J₁ J₂ (ball z₀ r) := by
  rcases le_or_gt r 0 with hr | hr
  · rw [ball_eq_empty.2 hr]; exact eqOn_empty _ _
  have hz : z₀ ∈ ball z₀ r := mem_ball_self hr
  have hn := isOpen_ball.mem_nhds hz
  have dF := (Quad.differentiable_f c).iterate k
  have hne : deriv (f c)^[k] (J₁ z₀) ≠ 0 := by
    intro h0
    have h3 := (dF (J₁ z₀)).hasDerivAt.comp z₀ (d1.differentiableAt hn).hasDerivAt
    have h4 : ((f c)^[k] ∘ J₁) =ᶠ[𝓝 z₀] id := eventually_of_mem hn h1
    have h5 := h3.unique (h4.hasDerivAt_iff.2 (hasDerivAt_id z₀))
    rw [h0, zero_mul] at h5
    exact zero_ne_one h5
  have hs : HasStrictDerivAt (f c)^[k] (deriv (f c)^[k] (J₁ z₀)) (J₁ z₀) := (dF.analyticAt _).hasStrictDerivAt
  obtain ⟨U, hU, hinj⟩ : ∃ U ∈ 𝓝 (J₁ z₀), InjOn (f c)^[k] U := by
    have hs' := hs.hasStrictFDerivAt_equiv hne
    exact ⟨_, (hs'.toOpenPartialHomeomorph _).open_source.mem_nhds hs'.mem_toOpenPartialHomeomorph_source,
      (hs'.toOpenPartialHomeomorph _).injOn⟩
  have hev : J₁ =ᶠ[𝓝 z₀] J₂ := by
    filter_upwards [hn, (d1.differentiableAt hn).continuousAt.preimage_mem_nhds hU,
      (d2.differentiableAt hn).continuousAt.preimage_mem_nhds (by rw [← h]; exact hU)] with z h3 h4 h5
    exact hinj h4 h5 ((h1 z h3).trans (h2 z h3).symm)
  exact (d1.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_eventuallyEq (d2.analyticOnNhd isOpen_ball)
    (convex_ball _ _).isPreconnected hz hev

end coord

end MLC.Ident
