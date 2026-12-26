/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaInvariant
public import Mathlib.Data.Fintype.EquivFin

/-!
# Fixed points in Σ-products of separable spaces

A countable power occurs as a retract. For separable T₁ factors,
invariant countable subproducts also give the converse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A : Type*} [TopologicalSpace X] {b : A → X}

/-- Fixed points on the countable power suffice for each finite or countable power. -/
theorem fixed_countable (h : FixedPointProperty (ℕ → X)) (C : Type*) [Countable C] :
    FixedPointProperty (C → X) := by
  constructor
  intro f hf
  cases isEmpty_or_nonempty C with
  | inl hc => exact ⟨isEmptyElim, Subsingleton.elim _ _⟩
  | inr hc =>
    obtain ⟨e, he⟩ := Countable.exists_injective_nat C
    let r (y : ℕ → X) (i : C) := y (e i)
    let s (z : C → X) (n : ℕ) := z (Function.invFun e n)
    have hr : Continuous r := continuous_pi fun _ ↦ continuous_apply _
    have hs : Continuous s := continuous_pi fun _ ↦ continuous_apply _
    obtain ⟨y, hy⟩ := h.out (s ∘ f ∘ r) (hs.comp (hf.comp hr))
    refine ⟨r y, funext fun i ↦ ?_⟩
    exact (congrArg (f (r y)) (Function.leftInverse_invFun he i)).symm.trans
      (congrFun hy (e i))

/-- A fixed point in an invariant countable subproduct is a fixed point of the selfmap. -/
theorem fixed_of_power [T1Space X] [SeparableSpace X] (h : FixedPointProperty (ℕ → X)) :
    FixedPointProperty (sigmaSet b) := by
  constructor
  intro f hf
  obtain ⟨C, hc, he⟩ := invariant hf
  have : Countable C := hc.to_subtype
  obtain ⟨y, hy⟩ := (fixed_countable h C).out (read C ∘ f ∘ fill b hc)
    ((continuous_read C).comp (hf.comp (continuous_fill b hc)))
  exact ⟨fill b hc y, (fill_read hc (he (fill_mem hc y))).symm.trans
    (congrArg (fill b hc) hy)⟩

/-- Projecting onto countably many coordinates shows necessity. -/
theorem power_of_fixed [Infinite A] (h : FixedPointProperty (sigmaSet b)) :
    FixedPointProperty (ℕ → X) := by
  let e := Infinite.natEmbedding A
  let d := Equiv.ofInjective e e.injective
  let r (x : sigmaSet b) (n : ℕ) := x.val (e n)
  let s (y : ℕ → X) := fill b (countable_range e) (y ∘ d.symm)
  have hr : Continuous r := continuous_pi fun _ ↦ continuous_project _
  have hs : Continuous s :=
    (continuous_fill b _).comp (continuous_pi fun _ ↦ continuous_apply _)
  constructor
  intro f hf
  obtain ⟨x, hx⟩ := h.out (s ∘ f ∘ r) (hs.comp (hf.comp hr))
  have hl (y : ℕ → X) : r (s y) = y := by
    funext n
    exact (fill_inside (countable_range e) (y ∘ d.symm) (d n).property).trans
      (congrArg y (d.symm_apply_apply n))
  exact ⟨r x, (hl (f (r x))).symm.trans (congrArg r hx)⟩

/-- The exact fixed-point criterion for separable T₁ factors. -/
theorem fixed_iff [Infinite A] [T1Space X] [SeparableSpace X] :
    FixedPointProperty (sigmaSet b) ↔ FixedPointProperty (ℕ → X) :=
  ⟨power_of_fixed, fixed_of_power⟩

end TopologyByExample.HomogeneousSigma
