/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.FanAssemblyCounterexample
import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Perfect maps of `C_p(X)` onto powers of the real line

Let `X` be the sum of a discrete space and a convergent sequence `Y`. The space `C_p(Y)` is
separable and metrizable, so it is realcompact and embeds as a closed subspace, containing zero,
into some power `ℝ ^ ι`. If the discrete summand has two points for each element of `ι`, then
`C_p(X)` is a closed subspace of `(ℝ × ℝ × ℝ) ^ ι` containing all points with third
coordinates zero. The map `(r, x, t) ↦ (|r| + |t| + i x) ^ 2` is proper, and it is onto the plane
already for `t = 0`, since every complex number has a square root with nonnegative real part.
Its power therefore restricts to a perfect map of `C_p(X)` onto a power of the plane. As `X` is
not discrete, this answers three questions of Tkachuk in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PerfectSquare

open TkachukCpOpenProblems

/-- The square of `|r| + |t| + i x`. -/
private def P (p : ℝ × ℝ × ℝ) : ℝ × ℝ :=
  ((|p.1| + |p.2.2|) ^ 2 - p.2.1 ^ 2, 2 * (|p.1| + |p.2.2|) * p.2.1)

private theorem continuous_P : Continuous P := by unfold P; fun_prop

private theorem isProperMap_P : IsProperMap P := by
  refine isProperMap_iff_isCompact_preimage.2 ⟨continuous_P, fun S hS ↦ ?_⟩
  obtain ⟨M, hM⟩ := hS.isBounded.subset_closedBall 0
  refine (isCompact_closedBall (0 : ℝ × ℝ × ℝ) (2 * M + 1)).of_isClosed_subset
    (hS.isClosed.preimage continuous_P) fun p hp ↦ ?_
  obtain ⟨r, x, t⟩ := p
  have h := hM hp
  rw [mem_closedBall_zero_iff, P, Prod.norm_mk, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs]
    at h
  dsimp only at h
  obtain ⟨h1, h2⟩ := h
  have hr := abs_nonneg r
  have ht := abs_nonneg t
  set q := |r| + |t| with hq
  have hq0 : 0 ≤ q := by positivity
  have hM0 : 0 ≤ M := (abs_nonneg _).trans h1
  have h3 : (q ^ 2 + x ^ 2) ^ 2 ≤ (2 * M) ^ 2 := by
    have e : (q ^ 2 + x ^ 2) ^ 2 = (q ^ 2 - x ^ 2) ^ 2 + (2 * q * x) ^ 2 := by ring
    have h1' := sq_le_sq' (abs_le.1 h1).1 (abs_le.1 h1).2
    have h2' := sq_le_sq' (abs_le.1 h2).1 (abs_le.1 h2).2
    nlinarith
  have h4 : q ^ 2 + x ^ 2 ≤ 2 * M := (sq_le_sq₀ (by positivity) (by positivity)).1 h3
  rw [mem_closedBall_zero_iff, Prod.norm_mk, Prod.norm_mk, max_le_iff, max_le_iff,
    Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs]
  have hx := sq_abs x
  refine ⟨?_, ?_, ?_⟩
  · nlinarith [sq_nonneg (q - 1)]
  · nlinarith [sq_nonneg (|x| - 1), sq_nonneg q]
  · nlinarith [sq_nonneg (q - 1)]

private theorem exists_P (z : ℝ × ℝ) : ∃ r x, P (r, x, 0) = z := by
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (⟨z.1, z.2⟩ : ℂ) (n := 2) two_pos
  have h1 : w.re ^ 2 - w.im ^ 2 = z.1 := by
    have := congrArg Complex.re hw
    simpa [pow_two] using this
  have h2 : 2 * w.re * w.im = z.2 := by
    have := congrArg Complex.im hw
    simp only [pow_two, Complex.mul_im] at this
    linarith
  rcases le_total 0 w.re with h | h
  · refine ⟨w.re, w.im, Prod.ext ?_ ?_⟩ <;> simp [P, abs_of_nonneg h, h1, h2]
  · refine ⟨w.re, -w.im, Prod.ext ?_ ?_⟩
    · simp [P, h1]
    · simp only [P, abs_of_nonpos h, abs_zero, add_zero]
      linarith

/-- A power of a sum of three real lines, regrouped. -/
private def regroup (ι : Type) : ((ι ⊕ ι → ℝ) × (ι → ℝ)) ≃ₜ (ι → ℝ × ℝ × ℝ) where
  toFun p a := (p.1 (.inl a), p.1 (.inr a), p.2 a)
  invFun q := (Sum.elim (fun a ↦ (q a).1) fun a ↦ (q a).2.1, fun a ↦ (q a).2.2)
  left_inv p := Prod.ext (funext fun a ↦ by cases a <;> rfl) rfl
  right_inv q := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by
    refine .prodMk (continuous_pi fun a ↦ ?_) (by fun_prop)
    cases a <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> fun_prop

/-- A power of the plane as a power of the line. -/
private def ungroup (ι : Type) : (ι → ℝ × ℝ) ≃ₜ (ι ⊕ ι → ℝ) where
  toFun q := Sum.elim (fun a ↦ (q a).1) fun a ↦ (q a).2
  invFun p a := (p (.inl a), p (.inr a))
  left_inv p := rfl
  right_inv q := funext fun a ↦ by cases a <;> rfl
  continuous_toFun := by
    refine continuous_pi fun a ↦ ?_
    cases a <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> fun_prop
  continuous_invFun := by fun_prop

private def discreteCp (D : Type) [TopologicalSpace D] [DiscreteTopology D] :
    CpSpace D ≃ₜ (D → ℝ) where
  toFun f := f.val
  invFun f := ⟨f, continuous_of_discreteTopology⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal
  continuous_invFun := continuous_id.subtype_mk _

/-- If `C_p(Y)` is a closed subspace of a power of the line, then `C_p` of the sum of `Y` and a
suitable discrete space maps perfectly onto a power of the line. -/
private theorem exists_perfect (Y : Type) [TopologicalSpace Y] {ι : Type}
    {e : CpSpace Y → ι → ℝ} (he : IsClosedEmbedding e) [TopologicalSpace ι] [DiscreteTopology ι] :
    ∃ f : CpSpace ((ι ⊕ ι) ⊕ Y) → (ι ⊕ ι → ℝ), IsPerfectMap f := by
  let z : CpSpace Y := ⟨fun _ ↦ 0, continuous_const⟩
  let A : CpSpace ((ι ⊕ ι) ⊕ Y) → (ι → ℝ × ℝ × ℝ) := fun f ↦
    regroup ι (Prod.map (discreteCp (ι ⊕ ι)) (fun g ↦ e g + -e z)
      (Solutions.FanAssembly.cpSum (ι ⊕ ι) Y f))
  have hA : IsProperMap A :=
    (regroup ι).isProperMap.comp <| ((discreteCp (ι ⊕ ι)).isProperMap.prodMap
      ((Homeomorph.addRight (-e z)).isProperMap.comp he.isProperMap)).comp
        (Solutions.FanAssembly.cpSum (ι ⊕ ι) Y).isProperMap
  let F : CpSpace ((ι ⊕ ι) ⊕ Y) → (ι ⊕ ι → ℝ) := fun f ↦ ungroup ι (Pi.map (fun _ ↦ P) (A f))
  have hF : IsProperMap F :=
    (ungroup ι).isProperMap.comp ((IsProperMap.pi_map fun _ ↦ isProperMap_P).comp hA)
  refine ⟨F, hF.continuous, hF.isClosedMap, fun y ↦ ?_,
    fun y ↦ hF.isCompact_preimage isCompact_singleton⟩
  choose r x hrx using fun a : ι ↦ exists_P ((ungroup ι).symm y a)
  let g : CpSpace ((ι ⊕ ι) ⊕ Y) := (Solutions.FanAssembly.cpSum (ι ⊕ ι) Y).symm
    ((discreteCp (ι ⊕ ι)).symm (Sum.elim r x), z)
  have hg (a : ι) : A g a = (r a, x a, 0) := by
    have h1 : A g a = (r a, x a, e z a + -e z a) := by
      simp only [A, g, Homeomorph.apply_symm_apply]
      rfl
    rw [h1, add_neg_cancel]
  refine ⟨g, ?_⟩
  refine (ungroup ι).symm.injective (funext fun a ↦ ?_)
  rw [← hrx a, ← hg a]
  exact congrFun ((ungroup ι).symm_apply_apply (Pi.map (fun _ ↦ P) (A g))) a

/-- There is a nondiscrete Tychonoff space whose function space maps perfectly onto a power of
the line. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X) (κ : Type), T35Space X ∧
    ¬ DiscreteTopology X ∧ ∃ f : CpSpace X → (κ → ℝ), IsPerfectMap f := by
  let Y := OnePoint ℕ
  have hY : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  have hY2 : SecondCountableTopology (CpSpace Y) :=
    have : Countable Y := inferInstanceAs (Countable (Option ℕ))
    IsInducing.secondCountableTopology (f := fun f : CpSpace Y ↦ f.val) ⟨rfl⟩
  have hr : RealcompactSpace (CpSpace Y) := realcompactSpace_of_lindelofSpace
  obtain ⟨ι, e, he⟩ : ∃ (ι : Type) (e : CpSpace Y → ι → ℝ), IsClosedEmbedding e :=
    ⟨_, _, hr.isClosedEmbedding_realEvaluation⟩
  let t : TopologicalSpace ι := ⊥
  have hd : DiscreteTopology ι := ⟨rfl⟩
  refine ⟨(ι ⊕ ι) ⊕ Y, inferInstance, ι ⊕ ι, inferInstance, fun h ↦ ?_, exists_perfect Y he⟩
  have hYd : DiscreteTopology Y :=
    (IsEmbedding.inr (X := ι ⊕ ι) (Y := Y)).discreteTopology
  exact (Set.infinite_univ (α := Y)).not_finite (isCompact_univ.finite_of_discrete)

/-- **TBE-OP-2306**, negative answer. -/
theorem op2306 : ¬ CpPerfectMapOntoRealPowerImpliesDiscrete := fun h ↦ by
  obtain ⟨X, _, κ, hX, hd, hf⟩ := exists_space
  exact hd (h X κ hX hf)

/-- **TBE-OP-3535**, negative answer. -/
theorem op3535 : ¬ CpPerfectMapOntoCompleteMetricProductImpliesDiscrete := fun h ↦ by
  obtain ⟨X, _, κ, hX, hd, hf⟩ := exists_space
  exact hd (h X κ (fun _ ↦ ℝ) hX (fun _ ↦ inferInstance) hf)

/-- **TBE-OP-3910**, negative answer. -/
theorem op3910 : ¬ CpPerfectMapOntoPolishProductImpliesDiscrete := fun h ↦ by
  obtain ⟨X, _, κ, hX, hd, hf⟩ := exists_space
  exact hd (h X κ (fun _ ↦ ℝ) hX (fun _ ↦ inferInstance) hf)

end TopologyByExample.OpenProblems.Resolved.PerfectSquare

end
