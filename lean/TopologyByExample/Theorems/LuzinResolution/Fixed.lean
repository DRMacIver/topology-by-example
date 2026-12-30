/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Cubical
public import TopologyByExample.Theorems.FixedMore

/-!
# Fixed points on arbitrary products of resolutions

Cubes have the fixed-point property. Approximate retractions
onto such cubes give fixed points in products of resolutions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- The fixed-point property passes through approximations of the
identity by maps factoring through a fixed-point space. -/
theorem fixed_approximation {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] (hy : FixedPointProperty Y)
    (ha : ∀ R : Set (X × X), IsOpen R → (∀ p, (p, p) ∈ R) →
      ∃ (f : C(X, Y)) (g : C(Y, X)), ∀ p, (p, g (f p)) ∈ R) :
    FixedPointProperty X := by
  refine ⟨fun h hh ↦ ?_⟩
  by_contra hn
  let R := {a : X × X | a.1 ≠ h a.2}
  have hr : IsOpen R := isOpen_ne_fun continuous_fst (hh.comp continuous_snd)
  obtain ⟨f, g, hd⟩ := ha R hr fun p hp ↦ hn ⟨p, Eq.symm hp⟩
  obtain ⟨y, he⟩ := hy.out (fun y ↦ f (h (g y)))
    (f.continuous.comp (hh.comp g.continuous))
  exact hd (h (g y)) (congrArg (h ∘ g) he.symm)

/-- The resolution has the fixed-point property for arbitrary
sites, and this remains true on products of any cardinality. -/
theorem fixed_product {ι : Type*} (E : ι → Set ℝ) :
    FixedPointProperty (∀ i, Space (E i)) := by
  refine fixed_approximation (fixedPoint_cube (ι × Fin 3)) fun R ho hr ↦ ?_
  obtain ⟨f, g, -, h⟩ := Products.cubical ho hr
  exact ⟨f, g, h⟩

/-- In particular every self-map of a single resolution has a fixed point. -/
theorem fixed (E : Set ℝ) : FixedPointProperty (Space E) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨p, hp⟩ := (fixed_product fun _ : Unit ↦ E).out
    (fun p _ ↦ f (p ())) (continuous_pi fun _ ↦ hf.comp (continuous_apply ()))
  exact ⟨p (), congrFun hp ()⟩

end TopologyByExample.LuzinResolution
