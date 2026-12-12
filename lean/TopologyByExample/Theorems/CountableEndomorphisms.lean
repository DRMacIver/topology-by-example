/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Spaces with countably many continuous self-maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- There are at most countably many continuous endomorphisms of the space. -/
class CountableEndomorphisms (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countability of the set of continuous self-maps. -/
  out : Countable C(X, X)

/-- Conjugation identifies the sets of continuous self-maps. -/
theorem Homeomorph.countableEndomorphisms_iff (e : X ≃ₜ Y) :
    CountableEndomorphisms X ↔ CountableEndomorphisms Y := by
  let f := e.continuousMapCongr e
  constructor
  · intro h
    have := h.out
    exact ⟨f.symm.injective.countable⟩
  · intro h
    have := h.out
    exact ⟨f.injective.countable⟩

/-- On a finite space there are only finitely many functions to begin with. -/
theorem countableEndomorphisms_of_finite [Finite X] : CountableEndomorphisms X :=
  ⟨Function.Injective.countable (f := fun f : C(X, X) ↦ (f : X → X))
    (fun _ _ h ↦ DFunLike.coe_injective h)⟩

/-- Constant maps detect every point. -/
theorem countable_of_countableEndomorphisms [h : CountableEndomorphisms X] : Countable X := by
  have := h.out
  exact Function.Injective.countable (f := ContinuousMap.const X)
    (fun x _ he ↦ DFunLike.congr_fun he x)

/-- Homeomorphisms form a subset of the continuous self-maps. -/
theorem countableHomeos_of_countableEndomorphisms [h : CountableEndomorphisms X] :
    CountableHomeomorphismGroup X := by
  have := h.out
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g.toContinuousMap)
    (fun _ _ he ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun he x)⟩

end TopologyByExample
