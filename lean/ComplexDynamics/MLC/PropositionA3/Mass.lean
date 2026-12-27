/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit
public import MLC.LemmaA2

@[expose] public section

/-! # PropositionA3, Mass

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## Proposition A.3. The mass estimate along a chain of forward images

`F_j = P^j ∘ Φ` on an open set `V`, `F_m` injective. In the paper (A.11) is stated for an inverse branch `I` of `P^{-m}`
on `V`; there `Φ = I`. We also use `Φ` affine: then no inverse branch is needed. -/

section chain
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

/-- the pull-back of Levin's differential under `P^j ∘ Φ` -/
noncomputable def AA (Φ : ℂ → ℂ) (j : ℕ) (x : ℂ) : ℂ :=
  B.Q ((f c)^[j] (Φ x)) * deriv ((f c)^[j] ∘ Φ) x ^ 2

open Quad Quad.Levin MeasureTheory in
theorem chain_defect (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hd : B.dmult = 0) {m : ℕ} {V : Set ℂ} (hV : IsOpen V)
    {Φ : ℂ → ℂ} (hΦ : DifferentiableOn ℂ Φ V) (hinj : InjOn ((f c)^[m] ∘ Φ) V)
    (hpole : ∀ x ∈ V, (f c)^[m] (Φ x) ∉ range B.b) {ν : ℕ}
    (hν : ∀ z, ∑ j ∈ Finset.Icc 1 m, (((f c)^[j] ∘ Φ) '' V).indicator (fun _ => (1 : ℝ)) z ≤ ν) :
    ∃ G : ℂ → ℝ, IntegrableOn G V ∧ ∫ x in V, G x ≤ ν * (2 * π * Real.log ‖B.mult‖) ∧
      ∀ x ∈ V, 0 ≤ G x ∧ ∀ i k, i ≤ k → k ≤ m →
        ‖AA B Φ k x - AA B Φ i x‖ + ‖AA B Φ i x‖ - ‖AA B Φ k x‖ ≤ G x := by
  have hd' : (1 : ℂ) * (B.dmult / B.mult) = 0 := by rw [hd]; simp
  set D := B.levin h0 h1 1 hd' with hD
  have hQ : D.Q = B.Q := by rw [hD, B.levin_Q h0 h1 1 hd']; simp
  have hDb : D.b = B.b := rfl
  have hint0 : ∫ z, theta c D.Q z = 2 * π * Real.log ‖B.mult‖ := by
    have := (B.lemma_6_2_single h0 h1 hd').2.2
    rw [hD, B.levin_Q h0 h1 1 hd']; simpa using this
  set F : ℕ → ℂ → ℂ := fun j => (f c)^[j] ∘ Φ with hF
  have hVn : ∀ x ∈ V, V ∈ 𝓝 x := fun x hx => hV.mem_nhds hx
  have dF : ∀ j, ∀ x ∈ V, DifferentiableAt ℂ (F j) x := fun j x hx =>
    (differentiable_iterate c _ _).comp x (hΦ.differentiableAt (hVn x hx))
  have hcomp : ∀ j ≤ m, ∀ x, F m x = (f c)^[m - j] (F j x) := fun j hj x => by
    simp only [F, Function.comp_apply]
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hj]
  have hstep : ∀ j, F (j + 1) = f c ∘ F j := fun j => by
    funext x; simp only [F, Function.comp_apply]; rw [Function.iterate_succ_apply']
  have finj : ∀ j ≤ m, InjOn (F j) V := fun j hj x hx y hy h => by
    refine hinj hx hy ?_
    show F m x = F m y
    rw [hcomp j hj, hcomp j hj, h]
  have dne : ∀ j ≤ m, ∀ x ∈ V, deriv (F j) x ≠ 0 := fun j hj x hx =>
    Koebe.deriv_ne_zero_of_injOn hV (fun y hy => (dF j y hy).differentiableWithinAt) (finj j hj) hx
  have hd1 : ∀ j, ∀ x ∈ V, deriv (F (j + 1)) x = 2 * F j x * deriv (F j) x := fun j x hx => by
    rw [hstep]; exact ((hasDerivAt_f c _).comp x (dF j x hx).hasDerivAt).deriv
  have hne : ∀ j < m, ∀ x ∈ V, F j x ≠ 0 := fun j hj x hx h => by
    refine dne (j + 1) hj x hx ?_
    rw [hd1 j x hx, h]; simp
  have hp : ∀ j ≤ m, ∀ x ∈ V, F j x ∉ range D.b := by
    rintro j hj x hx ⟨i, hi⟩
    obtain ⟨i', hi'⟩ := D.iterate_b i (m - j)
    refine hpole x hx ⟨i', ?_⟩
    show D.b i' = F m x
    rw [← hi', hi, ← hcomp j hj]
  set T : ℕ → ℂ → ℝ := fun j x => ‖deriv (F j) x‖ ^ 2 * theta c D.Q (F j x) with hT
  have hTn : ∀ j, 1 ≤ j → j ≤ m → ∀ x ∈ V, 0 ≤ T j x := fun j hj hjm x hx => by
    refine mul_nonneg (sq_nonneg _) (D.theta_nonneg ?_ (hp j hjm x hx))
    obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    intro h
    rw [hstep, Function.comp_apply, f_eq] at h
    exact hne i (by omega) x hx (by simpa using h)
  have hfd : ∀ j, ∀ x ∈ V, HasFDerivWithinAt (F j)
      ((ContinuousLinearMap.toSpanSingleton ℂ (deriv (F j) x)).restrictScalars ℝ) V x :=
    fun j x hx => ((dF j x hx).hasDerivAt.hasFDerivAt.restrictScalars ℝ).hasFDerivWithinAt
  have hθ := D.integral_theta.1
  have hVm : MeasurableSet V := hV.measurableSet
  have hint : ∀ j ≤ m, IntegrableOn (T j) V := by
    intro j hj
    have := (integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume hVm (hfd j)
      (finj j hj) (theta c D.Q)).1 hθ.integrableOn
    simpa only [abs_det_smul, smul_eq_mul] using this
  have heq : ∀ j ≤ m, ∫ x in V, T j x = ∫ z in F j '' V, theta c D.Q z := by
    intro j hj
    rw [integral_image_eq_integral_abs_det_fderiv_smul volume hVm (hfd j) (finj j hj)]
    simp only [abs_det_smul, smul_eq_mul, T]
  have key : ∀ x ∈ V, ∀ k ≤ m, ∀ i ≤ k,
      ‖AA B Φ k x - AA B Φ i x‖ + ‖AA B Φ i x‖ - ‖AA B Φ k x‖ ≤ ∑ j ∈ Finset.Ioc i k, T j x := by
    intro x hx k hk i hik
    induction k, hik using Nat.le_induction with
    | base => simp
    | succ k hik ih =>
      have ih := ih (by omega)
      have st := D.one_step (w := F k x) (e := deriv (F k) x) (d := deriv (F (k + 1)) x)
        (hne k (by omega) x hx) (by have := hp (k + 1) hk x hx; rwa [hstep] at this) (hd1 k x hx)
      have e1 : f c (F k x) = F (k + 1) x := by rw [hstep]; rfl
      rw [e1, hQ] at st
      have st' : ‖AA B Φ (k + 1) x - AA B Φ k x‖ = ‖AA B Φ (k + 1) x‖ - ‖AA B Φ k x‖ + T (k + 1) x := by
        rw [hT]; rw [hQ]; exact st
      have tri : ‖AA B Φ (k + 1) x - AA B Φ i x‖ ≤ ‖AA B Φ (k + 1) x - AA B Φ k x‖ + ‖AA B Φ k x - AA B Φ i x‖ :=
        norm_sub_le_norm_sub_add_norm_sub _ _ _
      rw [Finset.sum_Ioc_succ_top (by omega)]
      linarith
  refine ⟨fun x => ∑ j ∈ Finset.Icc 1 m, T j x,
    integrable_finsetSum _ fun j hj => hint j (Finset.mem_Icc.1 hj).2, ?_, fun x hx => ⟨?_, ?_⟩⟩
  · rw [integral_finsetSum _ fun j hj => hint j (Finset.mem_Icc.1 hj).2,
      Finset.sum_congr rfl fun j hj => heq j (Finset.mem_Icc.1 hj).2, ← hint0]
    have hm : ∀ j ≤ m, MeasurableSet (F j '' V) := fun j hj =>
      hVm.image_of_continuousOn_injOn (fun x hx => (dF j x hx).continuousAt.continuousWithinAt) (finj j hj)
    have := D.sum_theta_le (m := m) (ν := ν) (E := fun j => F (j + 1) '' V)
      (fun j hj => hm _ hj) (fun z => by
        refine le_trans (le_of_eq ?_) (hν z)
        rw [Finset.range_eq_Ico, Finset.sum_Ico_add' (fun j => (F j '' V).indicator (fun _ => (1 : ℝ)) z) 0 m 1]
        rfl)
    refine le_trans (le_of_eq ?_) this
    rw [Finset.range_eq_Ico, Finset.sum_Ico_add' (fun j => ∫ z in F j '' V, theta c D.Q z) 0 m 1]
    rfl
  · exact Finset.sum_nonneg fun j hj => hTn j (Finset.mem_Icc.1 hj).1 (Finset.mem_Icc.1 hj).2 x hx
  · intro i k hik hk
    refine (key x hx k hk i hik).trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ fun j hj _ =>
      hTn j (Finset.mem_Icc.1 hj).1 (Finset.mem_Icc.1 hj).2 x hx)
    intro j hj
    have := Finset.mem_Ioc.1 hj
    exact Finset.mem_Icc.2 ⟨by omega, by omega⟩

end chain

end MLC.Ident
