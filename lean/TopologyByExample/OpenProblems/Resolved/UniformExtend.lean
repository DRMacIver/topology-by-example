/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformPush
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.Compact

/-!
# Extending homeomorphisms between compact sets of sequences

A homeomorphism between compact subsets of `ℝ ^ n × ℝ ^ ω` which preserves the first component
extends to a uniform homeomorphism of the whole space which preserves the first component.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformPush

variable {N : ℕ} {κ : Type*} [TopologicalSpace κ] [CompactSpace κ]

private noncomputable def retr {ι : Type*} (M : ι → ℝ) (x : ι → ℝ) : ι → ℝ :=
  fun i ↦ max (-M i) (min (M i) (x i))

private theorem uc_retr {ι : Type*} (M : ι → ℝ) : UniformContinuous (retr M) :=
  uniformContinuous_pi.2 fun i ↦
    ((LipschitzWith.id.const_min (M i)).const_max (-M i)).uniformContinuous.comp (uc_apply i)

private theorem retr_mem {ι : Type*} {M : ι → ℝ} (hM : ∀ i, 0 ≤ M i) (x : ι → ℝ) :
    retr M x ∈ Icc (-M) M :=
  ⟨fun _ ↦ le_max_left _ _, fun i ↦ max_le (by linarith [hM i]) (min_le_left _ _)⟩

private theorem retr_eq {ι : Type*} {M x : ι → ℝ} (h : ∀ i, |x i| ≤ M i) : retr M x = x := by
  funext i
  have := abs_le.1 (h i)
  rw [retr, min_eq_right this.2, max_eq_right this.1]

private theorem exists_bounds {ι : Type*} {i : κ → ι → ℝ} (hi : Continuous i) :
    ∃ M : ι → ℝ, (∀ j, 0 ≤ M j) ∧ ∀ k j, |i k j| ≤ M j := by
  have h (j : ι) : ∃ c : ℝ, 0 ≤ c ∧ ∀ k, |i k j| ≤ c := by
    obtain ⟨c, hc⟩ := isCompact_univ.exists_bound_of_continuousOn (f := fun k ↦ i k j)
      ((continuous_apply j).comp hi).continuousOn
    exact ⟨max c 0, le_max_right _ _, fun k ↦ (hc k (mem_univ k)).trans (le_max_left _ _)⟩
  choose M h0 hM using h
  exact ⟨M, h0, fun k j ↦ hM j k⟩

/-- A continuous function on a compact subset of the space extends to a uniformly continuous
function. -/
private theorem exists_uc_extension {i : κ → (Fin N → ℝ) × E} (hi : Continuous i)
    (hinj : Function.Injective i) {η : κ → E} (hη : Continuous η) :
    ∃ U : (Fin N → ℝ) × E → E, UniformContinuous U ∧ ∀ k, U (i k) = η k := by
  have hemb : IsClosedEmbedding i := hi.isClosedEmbedding hinj
  obtain ⟨M₁, h₁, hM₁⟩ := exists_bounds (continuous_fst.comp hi)
  obtain ⟨M₂, h₂, hM₂⟩ := exists_bounds (continuous_snd.comp hi)
  have h (n : ℕ) : ∃ u : (Fin N → ℝ) × E → ℝ, UniformContinuous u ∧ ∀ k, u (i k) = η k n := by
    obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hemb
      ⟨fun k ↦ η k n, (continuous_apply n).comp hη⟩
    have hB : IsCompact (Icc (-M₁) M₁ ×ˢ Icc (-M₂) M₂) := isCompact_Icc.prod isCompact_Icc
    have hr : UniformContinuous fun w : (Fin N → ℝ) × E ↦ (retr M₁ w.1, retr M₂ w.2) :=
      ((uc_retr M₁).comp uniformContinuous_fst).prodMk ((uc_retr M₂).comp uniformContinuous_snd)
    refine ⟨fun w ↦ g (retr M₁ w.1, retr M₂ w.2), ?_, fun k ↦ ?_⟩
    · rw [← uniformContinuousOn_univ]
      exact (hB.uniformContinuousOn_of_continuous g.continuous.continuousOn).comp
        hr.uniformContinuousOn fun w _ ↦ ⟨retr_mem h₁ _, retr_mem h₂ _⟩
    · dsimp only
      rw [show retr M₁ (i k).1 = (i k).1 from retr_eq (hM₁ k),
        show retr M₂ (i k).2 = (i k).2 from retr_eq (hM₂ k)]
      exact DFunLike.congr_fun hg k
  choose u hu hui using h
  exact ⟨fun w n ↦ u n w, uniformContinuous_pi.2 hu, fun k ↦ funext fun n ↦ hui n k⟩

private def shearSnd {Q : Type*} [UniformSpace Q] (U : Q × E → E) (hU : UniformContinuous U) :
    Q × (E × E) ≃ᵤ Q × (E × E) where
  toFun w := (w.1, w.2.1, w.2.2 + U (w.1, w.2.1))
  invFun w := (w.1, w.2.1, w.2.2 - U (w.1, w.2.1))
  left_inv w := by simp only [add_sub_cancel_right]
  right_inv w := by simp only [sub_add_cancel]
  uniformContinuous_toFun := by
    have h1 : UniformContinuous fun w : Q × (E × E) ↦ w.2.1 :=
      uniformContinuous_fst.comp uniformContinuous_snd
    have h2 : UniformContinuous fun w : Q × (E × E) ↦ w.2.2 :=
      uniformContinuous_snd.comp uniformContinuous_snd
    exact uniformContinuous_fst.prodMk
      (h1.prodMk (h2.add (hU.comp (uniformContinuous_fst.prodMk h1))))
  uniformContinuous_invFun := by
    have h1 : UniformContinuous fun w : Q × (E × E) ↦ w.2.1 :=
      uniformContinuous_fst.comp uniformContinuous_snd
    have h2 : UniformContinuous fun w : Q × (E × E) ↦ w.2.2 :=
      uniformContinuous_snd.comp uniformContinuous_snd
    exact uniformContinuous_fst.prodMk
      (h1.prodMk (h2.sub (hU.comp (uniformContinuous_fst.prodMk h1))))

/-- Two embeddings of a compact space with the same first component differ by a uniform
homeomorphism of the whole space that preserves the first component. -/
theorem exists_extension {i₁ i₂ : κ → (Fin N → ℝ) × E} (h₁ : Continuous i₁) (h₂ : Continuous i₂)
    (hj₁ : Function.Injective i₁) (hj₂ : Function.Injective i₂) (h : ∀ k, (i₁ k).1 = (i₂ k).1) :
    ∃ g : (Fin N → ℝ) × E ≃ᵤ (Fin N → ℝ) × E, (∀ w, (g w).1 = w.1) ∧ ∀ k, g (i₁ k) = i₂ k := by
  obtain ⟨Θ, hΘ, h0⟩ := exists_push ((isCompact_range h₁).union (isCompact_range h₂))
  let a (k : κ) : E := (Θ (i₁ k)).2.1
  let b (k : κ) : E := (Θ (i₂ k)).2.1
  have ha : Continuous a :=
    continuous_fst.comp (continuous_snd.comp (Θ.continuous.comp h₁))
  have hb : Continuous b :=
    continuous_fst.comp (continuous_snd.comp (Θ.continuous.comp h₂))
  have e₁ (k : κ) : Θ (i₁ k) = ((i₁ k).1, a k, 0) :=
    Prod.ext (hΘ _) (Prod.ext rfl (h0 _ (Or.inl (mem_range_self k))))
  have e₂ (k : κ) : Θ (i₂ k) = ((i₁ k).1, b k, 0) :=
    Prod.ext ((hΘ _).trans (h k).symm) (Prod.ext rfl (h0 _ (Or.inr (mem_range_self k))))
  obtain ⟨U, hU, hUi⟩ := exists_uc_extension (i := fun k ↦ ((i₁ k).1, a k))
    ((continuous_fst.comp h₁).prodMk ha) (fun k l hkl ↦ hj₁ (Θ.injective (by
      have h1 : (i₁ k).1 = (i₁ l).1 := (Prod.ext_iff.1 hkl).1
      have h2 : a k = a l := (Prod.ext_iff.1 hkl).2
      rw [e₁, e₁, h1, h2]))) hb
  obtain ⟨V, hV, hVi⟩ := exists_uc_extension (i := fun k ↦ ((i₁ k).1, b k))
    ((continuous_fst.comp h₁).prodMk hb) (fun k l hkl ↦ hj₂ (Θ.injective (by
      have h1 : (i₁ k).1 = (i₁ l).1 := (Prod.ext_iff.1 hkl).1
      have h2 : b k = b l := (Prod.ext_iff.1 hkl).2
      rw [e₂, e₂, h1, h2]))) ha
  let σ : (Fin N → ℝ) × (E × E) ≃ᵤ (Fin N → ℝ) × (E × E) :=
    (UniformEquiv.refl _).prodCongr (UniformEquiv.prodComm E E)
  refine ⟨Θ.trans <| (shearSnd U hU).trans <| σ.trans <| (shearSnd V hV).symm.trans Θ.symm,
    fun w ↦ ?_, fun k ↦ ?_⟩
  · have (v : (Fin N → ℝ) × (E × E)) : (Θ.symm v).1 = v.1 := by
      rw [← hΘ, Θ.apply_symm_apply]
    exact (this _).trans (hΘ w)
  · change Θ.symm ((shearSnd V hV).symm (σ (shearSnd U hU (Θ (i₁ k))))) = i₂ k
    refine Θ.injective ?_
    rw [Θ.apply_symm_apply, e₁, e₂]
    change ((i₁ k).1, 0 + U ((i₁ k).1, a k), a k - V ((i₁ k).1, 0 + U ((i₁ k).1, a k))) = _
    rw [hUi, zero_add, hVi, sub_self]

end TopologyByExample.OpenProblems.Resolved.UniformPush

end
