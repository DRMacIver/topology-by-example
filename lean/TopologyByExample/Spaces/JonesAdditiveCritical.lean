/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSlicing
public import TopologyByExample.Spaces.JonesAdditiveJets

/-!
# Countably many analytic critical values

On a set where every analytic tangent is killed by the differential,
an analytic function has countable image. Decompose by the order of
the first nonzero derivative and use induction on dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open Module

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {S : Set E} {g : E → ℝ}

private theorem step (h : Critical S g) (ih : CountBelow (finrank ℝ E)) :
    (g '' S).Countable := by
  let U := {x ∈ S | fderiv ℝ g x ≠ 0}
  let V (n : ℕ) := {x ∈ S | iteratedFDeriv ℝ n g x = 0 ∧ iteratedFDeriv ℝ (n + 1) g x ≠ 0}
  let W := {x ∈ S | ∀ n : ℕ, iteratedFDeriv ℝ (n + 1) g x = 0}
  have hu : (g '' U).Countable := by
    apply (h.mono (show U ⊆ S from fun _ hx ↦ hx.1)).countable_of_equations ih
    intro x hx
    obtain ⟨a, ha, hz, hn⟩ := h.equation hx.1 hx.2
    exact ⟨a, ha, fun y hy ↦ hz y hy.1, hn⟩
  have hv (n : ℕ) : (g '' V n).Countable := by
    apply (h.mono (show V n ⊆ S from fun _ hx ↦ hx.1)).countable_of_equations ih
    intro x hx
    obtain ⟨a, ha, hz, hn⟩ := jet_equation (h x hx.1).1 hx.2.2
    exact ⟨a, ha, fun y hy ↦ hz y hy.2.1, hn⟩
  have hw : (g '' W).Countable := by
    apply countable_of_local
    intro x hx
    refine ⟨{y | g y = g x}, locally_constant (h x hx.1).1 hx.2,
      (countable_singleton (g x)).mono ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hy.2
  apply (hu.union ((countable_iUnion hv).union hw)).mono
  rintro _ ⟨x, hx, rfl⟩
  by_cases h₀ : fderiv ℝ g x = 0
  · right
    by_cases ht : ∃ n, x ∈ V n
    · obtain ⟨n, hn⟩ := ht
      exact Or.inl (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩)
    right
    apply mem_image_of_mem
    refine ⟨hx, ?_⟩
    intro n
    induction n with
    | zero =>
      apply norm_eq_zero.mp
      simp [h₀]
    | succ n hn =>
      by_contra he
      exact ht ⟨n + 1, hx, hn, he⟩
  exact Or.inl (mem_image_of_mem _ ⟨hx, h₀⟩)

private theorem count_below (n : ℕ) : CountBelow n := by
  induction n with
  | zero =>
    intro F _ _ _ h
    exact (Nat.not_lt_zero _ h).elim
  | succ n ih =>
    intro F _ _ _ hn T u h
    apply step h
    intro Y _ _ _ hY
    exact ih (hY.trans_le (Nat.le_of_lt_succ hn))

/-- Real analytic functions with zero differential along all analytic
tangents take only countably many values. No regularity of the set
is required. -/
theorem Critical.countable (h : Critical S g) : (g '' S).Countable :=
  count_below (finrank ℝ E + 1) (Nat.lt_succ_self _) h

/-- All but countably many values admit a tangent changing the
function at each point of their fibre. -/
theorem regular_values (S : Set E) (hg : ContDiff ℝ ω g) :
    {t : ℝ | ∃ x ∈ S, g x = t ∧ ∀ v, Tangent S x v → fderiv ℝ g x v = 0}.Countable := by
  let T := {x ∈ S | ∀ v, Tangent S x v → fderiv ℝ g x v = 0}
  have ht : Critical T g := fun _ hx ↦ ⟨hg.contDiffAt, fun v hv ↦
    hx.2 v (hv.mono (fun _ hy ↦ hy.1))⟩
  apply ht.countable.mono
  rintro _ ⟨x, hx, rfl, he⟩
  exact ⟨x, ⟨hx, he⟩, rfl⟩

end TopologyByExample.JonesAdditive
