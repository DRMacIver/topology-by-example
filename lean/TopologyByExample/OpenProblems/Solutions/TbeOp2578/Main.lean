/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.CubeFixedPoint
public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.CountableDependence
public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.Perturbation
public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.Splitting

/-!
# `[0, 1]^{ω₁}` does not have the complete invariance property

A space has the *complete invariance property* if every nonempty closed subset is the set of
fixed points of some continuous self-map. Koszmider proved that no uncountable power of `[0, 1]`
(more generally, no uncountable product of nontrivial compact convex subsets of normed spaces)
has it. This file proves the case `[0, 1]^{ω₁}` (`not_completeInvariance_omegaOne`).

The argument, for the cube indexed by `J = ω₁ ⊕ ω₁` and the closed set `splitSet`:
suppose `f` is continuous with fixed-point set `splitSet`. Each coordinate of `f` depends on
countably many coordinates (`exists_countable_dependsOn`), so there is a countable ordinal `δ`
with a cofinal sequence such that the set `B` of coordinates of rank below `δ` is closed under
these dependences (`exists_closed_rank`); then the coordinates of `f` in `B` depend only on the
coordinates in `B`. For `z` in the cube let `H z y` agree with `z` on `B` and with
`f` evaluated at (`z` on `B`, `y` off `B`) off `B`. If `x` is a fixed point of `f`, every fixed
point of `H x` is a fixed point of `f` agreeing with `x` on `B` (Koszmider's Lemma 8). Applied to
the approximating points `approx δ m` and to the constant point `1`, this puts us in the situation
of the perturbation lemma `false_of_perturbation`, a contradiction. A bijection `ω₁ ≃ ω₁ ⊕ ω₁`
transfers the result to the cube indexed by `ω₁`.

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229, Theorems 12, 13 and 16 (read in full). The overall plan
(countable dependence, a closure ordinal, Lemma 8, and a contradiction with the fixed-point
property of the cube) is Koszmider's; the explicit splitting set, the single closure ordinal in
place of a stationary set, keeping the uncountable complement of `B` (which makes Koszmider's
Lemma 10 unnecessary) and the merged perturbation lemma are the agents' own simplifications.
Nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

variable {ι : Type*}

/-- The point equal to `z` on `B` and to `y` off `B`. -/
noncomputable def glue (B : Set ι) (z y : ι → unitInterval) : ι → unitInterval :=
  open Classical in fun j ↦ if j ∈ B then z j else y j

/-- Gluing is jointly continuous. -/
theorem continuous_glue (B : Set ι) :
    Continuous fun p : (ι → unitInterval) × (ι → unitInterval) ↦ glue B p.1 p.2 := by
  classical
  refine continuous_pi fun j ↦ ?_
  by_cases hj : j ∈ B
  · simp only [glue, hj, ite_true]
    exact (continuous_apply j).comp continuous_fst
  · simp only [glue, hj, ite_false]
    exact (continuous_apply j).comp continuous_snd

/-- Gluing twice on the same set keeps only the first point on `B`. -/
theorem glue_glue (B : Set ι) (z w y : ι → unitInterval) :
    glue B (glue B z w) y = glue B z y := by
  classical
  funext j
  by_cases hj : j ∈ B <;> simp [glue, hj]

/-- **No continuous self-map of the cube `ω₁ ⊕ ω₁ → [0, 1]` has fixed-point set `splitSet`.** -/
theorem fixedSet_ne_splitSet
    (f : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval))
    (hf : Continuous f) : {x | f x = x} ≠ splitSet := by
  classical
  intro hfix
  have hF : ∀ x, x ∈ splitSet ↔ f x = x := fun x ↦ by rw [← hfix]; rfl
  choose A hAc hAdep using fun j ↦
    exists_countable_dependsOn (fun x ↦ f x j) ((continuous_apply j).comp hf)
  obtain ⟨δ, s, hs, hcl⟩ := exists_closed_rank A hAc
  have hδ : ∃ s, IsCof δ s := ⟨s, hs⟩
  set B : Set (OmegaOne ⊕ OmegaOne) := {j | rk j < δ} with hBdef
  have hB : ∀ x y, (∀ j ∈ B, x j = y j) → ∀ j ∈ B, f x j = f y j :=
    fun x y hxy j hj ↦ hAdep j fun k hk ↦ hxy k (hcl j hj k hk)
  let H : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) →
      (OmegaOne ⊕ OmegaOne → unitInterval) := fun z y ↦ glue B z (f (glue B z y))
  have hHc : Continuous (Function.uncurry H) :=
    (continuous_glue B).comp (continuous_fst.prodMk (hf.comp (continuous_glue B)))
  -- Koszmider's Lemma 8.
  have hL8 : ∀ x ∈ splitSet, ∀ y, H x y = y → y ∈ splitSet ∧ ∀ j ∈ B, y j = x j := by
    intro x hx y hy
    have hyB : ∀ j ∈ B, y j = x j := fun j hj ↦ by
      have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      simp only [glue, hj, ite_true] at this
      exact this.symm
    have hg : glue B x y = y := funext fun j ↦ by
      by_cases hj : j ∈ B
      · simp only [glue, hj, ite_true, hyB j hj]
      · simp only [glue, hj, ite_false]
    refine ⟨(hF y).2 (funext fun j ↦ ?_), hyB⟩
    by_cases hj : j ∈ B
    · rw [hB y x hyB j hj, (hF x).1 hx, hyB j hj]
    · have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      rw [hg] at this
      simpa only [glue, hj, ite_false] using this
  let w : OmegaOne ⊕ OmegaOne → unitInterval := fun _ ↦ 1
  have hseqB : ∀ m, Sum.inr (seq δ m) ∈ B := fun m ↦ (seq_spec hδ).2.1 m
  -- Fixed points of `H` at a glued approximating point.
  have hZ : ∀ m y, H (glue B (approx δ m) w) y = y → y (Sum.inl δ) = par m := by
    intro m y hy
    have hy' : H (approx δ m) y = y := by simpa only [H, glue_glue] using hy
    obtain ⟨hyF, hyB⟩ := hL8 _ (approx_mem_splitSet δ m) y hy'
    refine splitSet_forced hyF hδ ?_
    rw [hyB _ (hseqB m), approx_inr_seq]
  -- The glued approximating points converge to `w`.
  have hlim : ∀ φ : ℕ → ℕ, Tendsto φ atTop atTop →
      Tendsto (fun k ↦ glue B (approx δ (φ k)) w) atTop (𝓝 w) := by
    intro φ hφ
    refine tendsto_pi_nhds.2 fun j ↦ ?_
    by_cases hj : j ∈ B
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hφ.eventually (eventually_approx_eq_one hδ hj)] with k hk
      simp only [glue, hj, ite_true, hk, w]
    · simp only [glue, hj, ite_false]
      exact tendsto_const_nhds
  have hmul : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_id.const_mul_atTop' (by norm_num)
  have hmul' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ Nat.le_succ (2 * k)) hmul
  have := fixedPointProperty_pi_unitInterval (OmegaOne ⊕ OmegaOne)
  refine false_of_perturbation (Sum.inl δ) H hHc w
    (range fun k ↦ glue B (approx δ (2 * k)) w) (range fun k ↦ glue B (approx δ (2 * k + 1)) w)
    (mem_closure_of_tendsto (hlim _ hmul) (Eventually.of_forall fun k ↦ mem_range_self k))
    (mem_closure_of_tendsto (hlim _ hmul') (Eventually.of_forall fun k ↦ mem_range_self k))
    ?_ ?_ ?_
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp [par]
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp [par]
  · intro y hy
    exact (hL8 w one_mem_splitSet y hy).1.1 (Sum.inl δ)

/-- **Koszmider's theorem for `[0, 1]^{ω₁}`.** Some nonempty closed subset of the cube
`ω₁ → [0, 1]` is not the fixed-point set of any continuous self-map. -/
theorem not_completeInvariance_omegaOne :
    ¬ ∀ F : Set (OmegaOne → unitInterval), IsClosed F → F.Nonempty →
      ∃ f : (OmegaOne → unitInterval) → (OmegaOne → unitInterval),
        Continuous f ∧ {x | f x = x} = F := by
  intro hcip
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne ⊕ OmegaOne) := Cardinal.eq.1 (by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk _)])
  let φ : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne → unitInterval) := fun x ↦ x ∘ e
  let ψ : (OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) :=
    fun y ↦ y ∘ e.symm
  have hψφ : ∀ x, ψ (φ x) = x := fun x ↦ funext fun j ↦ by simp [φ, ψ]
  have hφψ : ∀ y, φ (ψ y) = y := fun y ↦ funext fun i ↦ by simp [φ, ψ]
  have hφ : Continuous φ := continuous_pi fun i ↦ continuous_apply (e i)
  have hψ : Continuous ψ := continuous_pi fun j ↦ continuous_apply (e.symm j)
  obtain ⟨f, hf, hfix⟩ := hcip (ψ ⁻¹' splitSet) (isClosed_splitSet.preimage hψ)
    ⟨φ fun _ ↦ 1, by simpa only [mem_preimage, hψφ] using one_mem_splitSet⟩
  refine fixedSet_ne_splitSet (fun x ↦ ψ (f (φ x))) (hψ.comp (hf.comp hφ)) ?_
  ext x
  have : f (φ x) = φ x ↔ φ x ∈ ψ ⁻¹' splitSet := by rw [← hfix]; rfl
  simp only [mem_ofPred_eq, mem_preimage, hψφ] at this ⊢
  rw [← this]
  constructor
  · intro h
    rw [← hφψ (f (φ x)), h]
  · intro h
    rw [h, hψφ]

end TopologyByExample.CompleteInvariance
