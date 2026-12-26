/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Basic
public import TopologyByExample.Theorems.Banach.Reflexivity.Subspace
import Mathlib.Analysis.Normed.Operator.NNNorm

/-!
# Dual separability in reflexive spaces

A separable dual forces separability of the original normed space. In the other
direction, norming functionals for a dense sequence in a reflexive space span
a dense subspace of the dual. Applying this argument to closed subspaces gives
the Asplund property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The linear span is dense if the continuous annihilator is trivial. -/
theorem dense_span_of_forall_dual_eq_zero {s : Set E}
    (h : ∀ f : StrongDual ℝ E, (∀ x ∈ s, f x = 0) → f = 0) :
    Dense (Submodule.span ℝ s : Set E) := by
  intro x
  by_contra hn
  obtain ⟨f, c, hf, hc⟩ := geometric_hahn_banach_closed_point
    (Submodule.span ℝ s).convex.closure isClosed_closure hn
  have hz : f = 0 := by
    apply h
    intro y hy
    by_contra hne
    have hlt := hf _ (subset_closure ((Submodule.span ℝ s).smul_mem
      (c / f y) (Submodule.subset_span hy)))
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hne] at hlt
    exact lt_irrefl _ hlt
  have h0 := hf 0 (subset_closure (Submodule.zero_mem _))
  rw [map_zero] at h0
  rw [hz, zero_apply] at hc
  exact h0.not_ge hc.le

/-- Separability of the continuous dual implies separability of the normed space. -/
theorem separableSpace_of_separableDual (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace (StrongDual ℝ E)] : SeparableSpace E := by
  obtain ⟨f, hf⟩ := exists_dense_seq (StrongDual ℝ E)
  have ht (g : StrongDual ℝ E) : ∃ x, ‖x‖ ≤ 1 ∧ ‖g‖ / 2 ≤ ‖g x‖ := by
    by_cases h : g = 0
    · exact ⟨0, by simp, by simp [h]⟩
    obtain ⟨x, hx, hg⟩ := g.exists_lt_apply_of_lt_opNorm (half_lt_self (norm_pos_iff.mpr h))
    exact ⟨x, hx.le, hg.le⟩
  choose u hu hb using fun n ↦ ht (f n)
  suffices hd : Dense (Submodule.span ℝ (range u) : Set E) by
    exact isSeparable_univ_iff.mp (hd.closure_eq ▸
      ((countable_range u).isSeparable.span (R := ℝ)).closure)
  apply dense_span_of_forall_dual_eq_zero
  intro g hg
  have h : ∀ v ∈ range f, ‖v‖ / 2 ≤ ‖v - g‖ := by
    rintro _ ⟨n, rfl⟩
    refine (hb n).trans ?_
    calc
      ‖f n (u n)‖ = ‖(f n - g) (u n)‖ := by
        rw [sub_apply, hg _ (mem_range_self n), sub_zero]
      _ ≤ ‖f n - g‖ * ‖u n‖ := (f n - g).le_opNorm _
      _ ≤ ‖f n - g‖ := mul_le_of_le_one_right (norm_nonneg _) (hu n)
  have hl := le_on_closure h (by fun_prop) (by fun_prop) (hf g)
  rw [sub_self, norm_zero] at hl
  exact norm_le_zero_iff.mp (by linarith)

/-- Any total family of functionals on a reflexive space has norm-dense linear span. -/
theorem IsReflexive.dense_span_dual (h : IsReflexive E) {s : Set (StrongDual ℝ E)}
    (hs : ∀ x : E, (∀ f ∈ s, f x = 0) → x = 0) :
    Dense (Submodule.span ℝ s : Set (StrongDual ℝ E)) := by
  apply dense_span_of_forall_dual_eq_zero
  intro Φ hΦ
  obtain ⟨x, rfl⟩ := h Φ
  rw [hs x hΦ, map_zero]

/-- The continuous dual of a separable reflexive space is separable. -/
theorem IsReflexive.separableSpace_dual (h : IsReflexive E) [SeparableSpace E] :
    SeparableSpace (StrongDual ℝ E) := by
  obtain ⟨u, hu⟩ := exists_dense_seq E
  choose f hf he using fun n ↦ exists_dual_vector'' ℝ (u n)
  suffices hd : Dense (Submodule.span ℝ (range f) : Set (StrongDual ℝ E)) by
    exact isSeparable_univ_iff.mp (hd.closure_eq ▸
      ((countable_range f).isSeparable.span (R := ℝ)).closure)
  apply h.dense_span_dual
  intro x hx
  have hb : ∀ y ∈ range u, ‖y‖ ≤ ‖y - x‖ := by
    rintro _ ⟨n, rfl⟩
    calc
      ‖u n‖ = ‖f n (u n - x)‖ := by
        rw [map_sub, hx _ (mem_range_self n), sub_zero, he]
        simp
      _ ≤ 1 * ‖u n - x‖ := (f n).le_of_opNorm_le (hf n) _
      _ = ‖u n - x‖ := one_mul _
  simpa using le_on_closure hb (by fun_prop) (by fun_prop) (hu x)

/-- In a reflexive space, separability is equivalent to separability of the dual. -/
theorem IsReflexive.separableSpace_iff_dual (h : IsReflexive E) :
    SeparableSpace E ↔ SeparableSpace (StrongDual ℝ E) :=
  ⟨fun _ ↦ h.separableSpace_dual, fun _ ↦ separableSpace_of_separableDual E⟩

/-- Every reflexive space is Asplund. -/
theorem IsReflexive.isAsplund (h : IsReflexive E) : IsAsplund E :=
  fun S hS _ ↦ (h.submodule S hS).separableSpace_dual

end TopologyByExample.Banach
