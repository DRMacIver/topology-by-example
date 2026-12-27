/-
Copyright (c) 2026 Will (Ziang) Li, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Will (Ziang) Li, David R. MacIver
-/
-- Changed for the MLC project (port to Lean 4.36.0); see ported/CHANGES.md
-- Adapted for Topology by Example. See the ComplexDynamics port notes.
module

public import Mathlib.Analysis.Complex.CoveringMap
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Order.ProjIcc

/-!
# Continuous logarithms on retracts

The interval and rectangle statements come from `NoWanderingDomains` via the MLC port.
Precomposition with a retraction extends the function without introducing zeros. The exponential
covering then gives a continuous logarithm throughout the ambient space.

This file was adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace NoWanderingDomains

/-- A nonvanishing continuous function on a retract of a simply connected, locally path connected
space has a continuous logarithm defined throughout the ambient space. -/
theorem continuous_log_lift_of_retraction {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X] {s : Set X} {r : X → X}
    (hr : Continuous r) (hmem : ∀ x, r x ∈ s) (hfix : Set.EqOn r id s)
    {u : X → ℂ} (hu : ContinuousOn u s) (hne : ∀ x ∈ s, u x ≠ 0) :
    ∃ L : X → ℂ, Continuous L ∧ ∀ x ∈ s, Complex.exp (L x) = u x := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  let f : C(X, ℂ) := ⟨u ∘ r, hu.comp_continuous hr hmem⟩
  have hf (x : X) : f x ≠ 0 := hne _ (hmem x)
  obtain ⟨L, ⟨-, hL⟩, -⟩ := Complex.isCoveringMapOn_exp.existsUnique_continuousMap_lifts
    f (Complex.exp_log (hf x₀)) hf
  exact ⟨L, L.continuous, fun x hx ↦ (congrFun hL x).trans (congrArg u (hfix hx))⟩

/-- A nonvanishing continuous function on a closed interval has a continuous logarithm. -/
theorem continuous_log_lift_of_continuous_ne_zero_Icc
    {a b : ℝ} (hab : a ≤ b) (u : ℝ → ℂ)
    (hu_cont : ContinuousOn u (Set.Icc a b))
    (hu_ne : ∀ t ∈ Set.Icc a b, u t ≠ 0) :
    ∃ L : ℝ → ℂ, Continuous L ∧
      ∀ t ∈ Set.Icc a b, Complex.exp (L t) = u t := by
  refine continuous_log_lift_of_retraction (r := fun x ↦ ↑(Set.projIcc a b hab x))
    (continuous_subtypeVal.comp continuous_projIcc)
    (fun x ↦ (Set.projIcc a b hab x).property) ?_ hu_cont hu_ne
  intro x hx
  exact congrArg Subtype.val (Set.projIcc_of_mem hab hx)

/-- A nonvanishing continuous function on a closed rectangle has a continuous logarithm. -/
theorem continuous_log_lift_param_of_continuous_ne_zero
    {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (u : ℝ → ℝ → ℂ)
    (hu_cont : ContinuousOn (Function.uncurry u) (Set.Icc a b ×ˢ Set.Icc c d))
    (hu_ne : ∀ s ∈ Set.Icc a b, ∀ t ∈ Set.Icc c d, u s t ≠ 0) :
    ∃ L : ℝ → ℝ → ℂ, Continuous (Function.uncurry L) ∧
      ∀ s ∈ Set.Icc a b, ∀ t ∈ Set.Icc c d, Complex.exp (L s t) = u s t := by
  let r : ℝ × ℝ → ℝ × ℝ := fun x ↦ (Set.projIcc a b hab x.1, Set.projIcc c d hcd x.2)
  have hr : Continuous r := by unfold r; fun_prop
  have hmem (x : ℝ × ℝ) : r x ∈ Set.Icc a b ×ˢ Set.Icc c d :=
    ⟨(Set.projIcc a b hab _).property, (Set.projIcc c d hcd _).property⟩
  have hfix : Set.EqOn r id (Set.Icc a b ×ˢ Set.Icc c d) := by
    intro x hx
    simp only [r, Set.projIcc_of_mem hab hx.1, Set.projIcc_of_mem hcd hx.2, id_eq]
  obtain ⟨L, hL, he⟩ := continuous_log_lift_of_retraction hr hmem hfix hu_cont
    (fun x hx ↦ hu_ne _ hx.1 _ hx.2)
  exact ⟨fun s t ↦ L (s, t), hL, fun s hs t ht ↦ he (s, t) ⟨hs, ht⟩⟩

end NoWanderingDomains
