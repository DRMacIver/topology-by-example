/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Tangents tested by analytic equations

Analytic equations vanishing on a set give linear restrictions on
tangent vectors. The chain rule preserves these restrictions under
parametrization. This definition works on singular sets as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

variable {E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Tangent condition imposed by the analytic scalar equations on a set. -/
def Tangent (S : Set E) (x v : E) : Prop :=
  ∀ a : E → ℝ, ContDiffAt ℝ ω a x → (∀ y ∈ S, a y = 0) → fderiv ℝ a x v = 0

/-- A function analytic along a set whose differential there kills every tangent vector. -/
def Critical (S : Set E) (g : E → ℝ) : Prop :=
  ∀ x ∈ S, ContDiffAt ℝ ω g x ∧ ∀ v, Tangent S x v → fderiv ℝ g x v = 0

variable {S T : Set E} {x v : E} {g : E → ℝ}

theorem Tangent.mono (h : Tangent T x v) (ht : T ⊆ S) : Tangent S x v :=
  fun a ha hz ↦ h a ha fun y hy ↦ hz y (ht hy)

theorem Critical.mono (h : Critical S g) (ht : T ⊆ S) : Critical T g :=
  fun p hp ↦ ⟨(h p (ht hp)).1, fun w hw ↦ (h p (ht hp)).2 w (hw.mono ht)⟩

theorem Tangent.map {U : Set F} {ψ : E → F} (h : Tangent S x v)
    (ha : ContDiffAt ℝ ω ψ x) (hm : MapsTo ψ S U) :
    Tangent U (ψ x) (fderiv ℝ ψ x v) := by
  intro a h₁ h₂
  have ht := h (a ∘ ψ) (h₁.comp x ha) (fun y hy ↦ h₂ _ (hm hy))
  rw [fderiv_comp x (h₁.differentiableAt (by simp)) (ha.differentiableAt (by simp))] at ht
  exact ht

theorem Critical.comp {U : Set F} {ψ : F → E} (h : Critical S g)
    (ha : ∀ p ∈ U, ContDiffAt ℝ ω ψ p) (hm : MapsTo ψ U S) :
    Critical U (g ∘ ψ) := by
  intro p hp
  obtain ⟨hg, hv⟩ := h _ (hm hp)
  refine ⟨hg.comp p (ha p hp), fun v ht ↦ ?_⟩
  rw [fderiv_comp p (hg.differentiableAt (by simp)) ((ha p hp).differentiableAt (by simp))]
  exact hv _ (ht.map (ha p hp) hm)

/-- A function with nonvanishing differential on a critical set supplies
a nontrivial analytic equation on the set at that point. -/
theorem Critical.equation (h : Critical S g) (hx : x ∈ S) (hd : fderiv ℝ g x ≠ 0) :
    ∃ a : E → ℝ, ContDiffAt ℝ ω a x ∧ (∀ y ∈ S, a y = 0) ∧ fderiv ℝ a x ≠ 0 := by
  by_contra! hn
  apply hd
  ext w
  apply (h x hx).2
  intro a ha hz
  rw [hn a ha hz]
  rfl

end TopologyByExample.JonesAdditive
