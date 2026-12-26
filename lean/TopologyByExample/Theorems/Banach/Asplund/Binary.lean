/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Basic
public import Mathlib.Analysis.Normed.Module.WeakDual

/-!
# A binary interpolation obstruction to the Asplund property

On a bounded sequence in an Asplund space, functionals with a fixed norm
bound cannot realize all finite binary patterns. Weak-star compactness
would give every infinite binary pattern on the sequence. This contradicts
separability of the dual of the closed span of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Finite interpolation by uniformly bounded linear functionals gives simultaneous
interpolation, by Banach–Alaoglu. -/
theorem exists_dual_of_finite_interpolation {ι : Type*} (x : ι → E) (a : ι → ℝ) (C : ℝ)
    (h : ∀ F : Finset ι, ∃ f : StrongDual ℝ E, ‖f‖ ≤ C ∧ ∀ i ∈ F, f (x i) = a i) :
    ∃ f : StrongDual ℝ E, ‖f‖ ≤ C ∧ ∀ i, f (x i) = a i := by
  classical
  let B : Set (WeakDual ℝ E) := WeakDual.toStrongDual ⁻¹' closedBall 0 C
  let K (F : Finset ι) := B ∩ ⋂ i ∈ F, {f : WeakDual ℝ E | f (x i) = a i}
  have ha : Antitone K := fun _ _ hF ↦ inter_subset_inter_right _ (biInter_subset_biInter_left hF)
  have hc (F : Finset ι) : IsClosed (K F) := by
    refine (WeakDual.isClosed_closedBall 0 C).inter (isClosed_biInter fun i _ ↦ ?_)
    exact isClosed_eq (WeakDual.continuous_eval continuous_id (x i)) continuous_const
  have hn (F : Finset ι) : (K F).Nonempty := by
    obtain ⟨f, hf, he⟩ := h F
    exact ⟨f.toWeakDual, mem_closedBall_zero_iff.mpr hf, mem_iInter₂.mpr he⟩
  have hb : IsCompact B := WeakDual.isCompact_closedBall _ _
  obtain ⟨f, hf⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    K ha.directed_ge hn (fun F ↦ hb.of_isClosed_subset (hc F) inter_subset_left) hc
  exact ⟨f.toStrongDual, mem_closedBall_zero_iff.mp (mem_iInter.mp hf ∅).1,
    fun i ↦ mem_iInter₂.mp (mem_iInter.mp hf {i}).2 i (Finset.mem_singleton_self i)⟩

/-- A bounded sequence on which arbitrary binary values can be prescribed by
bounded linear functionals cannot live in a space with separable dual. -/
theorem not_separableDual_of_binary_interpolation (x : ℕ → E) {R : ℝ} (hx : ∀ i, ‖x i‖ ≤ R)
    (h : ∀ a : ℕ → ℝ, (∀ i, a i = 0 ∨ a i = 1) → ∃ f : StrongDual ℝ E, ∀ i, f (x i) = a i) :
    ¬ SeparableSpace (StrongDual ℝ E) := by
  intro hs
  obtain ⟨g, hg⟩ := exists_dense_seq (StrongDual ℝ E)
  let a (i : ℕ) : ℝ := if g i (x i) < 1 / 2 then 1 else 0
  obtain ⟨f, hf⟩ := h a (fun i ↦ by unfold a; split <;> simp)
  have hR : 0 < R + 1 := add_pos_of_nonneg_of_pos ((norm_nonneg _).trans (hx 0)) zero_lt_one
  obtain ⟨i, hi⟩ := Metric.denseRange_iff.mp hg f (1 / 2 / (R + 1)) (by positivity)
  rw [dist_eq_norm, lt_div_iff₀ hR] at hi
  have hle : ‖(f - g i) (x i)‖ < 1 / 2 :=
    ((f - g i).le_opNorm_of_le ((hx i).trans (le_add_of_nonneg_right zero_le_one))).trans_lt hi
  rw [sub_apply, hf, Real.norm_eq_abs, abs_lt] at hle
  unfold a at hle
  split at hle <;> linarith

/-- If finite binary patterns on a bounded sequence can be interpolated in a
fixed dual ball, the space is not Asplund. -/
theorem not_isAsplund_of_binary_interpolation (x : ℕ → E) {R : ℝ} (hx : ∀ i, ‖x i‖ ≤ R)
    (C : ℝ) (h : ∀ a : ℕ → ℝ, (∀ i, a i = 0 ∨ a i = 1) →
      ∀ F : Finset ℕ, ∃ f : StrongDual ℝ E, ‖f‖ ≤ C ∧ ∀ i ∈ F, f (x i) = a i) :
    ¬ IsAsplund E := by
  intro hs
  let W := (Submodule.span ℝ (range x)).topologicalClosure
  let y (i : ℕ) : W := ⟨x i, (Submodule.span ℝ (range x)).le_topologicalClosure
    (Submodule.subset_span ⟨i, rfl⟩)⟩
  have hw : SeparableSpace W :=
    ((countable_range x).isSeparable.span (R := ℝ)).closure.separableSpace
  have hd := hs W (Submodule.isClosed_topologicalClosure _) hw
  refine not_separableDual_of_binary_interpolation y (R := R) hx ?_ hd
  intro a ha
  suffices ∃ f : StrongDual ℝ W, ‖f‖ ≤ C ∧ ∀ i, f (y i) = a i by
    obtain ⟨f, _, hf⟩ := this
    exact ⟨f, hf⟩
  apply exists_dual_of_finite_interpolation
  intro F
  obtain ⟨f, hf, he⟩ := h a ha F
  refine ⟨f.comp W.subtypeL, ?_, he⟩
  exact ContinuousLinearMap.opNorm_le_bound _ ((norm_nonneg _).trans hf)
    fun v ↦ f.le_of_opNorm_le hf v.val

/-- Right translates of a matrix coefficient of an isometric action on an
Asplund space cannot realize every finite binary pattern on a sequence. -/
theorem IsAsplund.not_binary_coefficient {G : Type*} [Group G] (h : IsAsplund E)
    (π : G → E →L[ℝ] E) (hn : ∀ g x, ‖π g x‖ = ‖x‖)
    (hm : ∀ g k x, π (g * k) x = π g (π k x))
    (v : E) (ψ : StrongDual ℝ E) (a : ℕ → G) :
    ¬ ∀ t : ℕ → ℝ, (∀ i, t i = 0 ∨ t i = 1) →
      ∀ F : Finset ℕ, ∃ b, ∀ i ∈ F, ψ (π (a i * b)⁻¹ v) = t i := by
  intro hp
  refine not_isAsplund_of_binary_interpolation (fun i ↦ π (a i)⁻¹ v)
    (R := ‖v‖) (fun i ↦ (hn _ _).le) ‖ψ‖ ?_ h
  intro t ht F
  obtain ⟨b, hb⟩ := hp t ht F
  refine ⟨ψ.comp (π b⁻¹), ?_, fun i hi ↦ ?_⟩
  · refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun x ↦ ?_
    simpa only [hn, ContinuousLinearMap.comp_apply] using ψ.le_opNorm (π b⁻¹ x)
  · rw [← hb i hi, mul_inv_rev, hm, ContinuousLinearMap.comp_apply]

end TopologyByExample.Banach
