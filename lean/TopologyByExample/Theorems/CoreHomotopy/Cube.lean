/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Signs
import TopologyByExample.Theorems.CoreHomotopy.Glue
import TopologyByExample.Theorems.CoreHomotopy.GroupModels
import TopologyByExample.Theorems.CoreHomotopy.HomologyModels
import TopologyByExample.Theorems.CoreHomotopy.Spheres
import TopologyByExample.Theorems.CoreHomotopy.Prescribe

/-!
# The seven homotopy and homology coordinates

Every pattern of the six signs occurs on a path-connected countable
T₀ Alexandrov space, even with any prescribed integer as the rational
Euler characteristic. The models need only a finite iteration of wedges.
Choose a point or one of six spaces failing just one condition, then
adjust the Euler characteristic with aspherical homology spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open IndependentProjection

/-- The six signs can be prescribed simultaneously, retaining finite total
rational homology. -/
theorem all_signs (a g t f u q : Bool) : Possible a g t f u q := by
  have hp : Possible true true true true true true := ⟨1, point⟩
  have ha : Possible a true true true true true := by
    cases a
    · exact ⟨2, sphere⟩
    · exact hp
  have hg : Possible true g true true true true := by
    cases g
    · exact ⟨1, chain⟩
    · exact hp
  have ht : Possible true true t true true true := by
    cases t
    · exact ⟨1, induced⟩
    · exact hp
  have hf : Possible true true true f true true := by
    cases f
    · exact ⟨2, periodic⟩
    · exact hp
  have hu : Possible true true true true u true := by
    cases u
    · exact ⟨1, degree⟩
    · exact hp
  have hq : Possible true true true true true q := by
    cases q
    · exact ⟨0, circle⟩
    · exact hp
  simpa only [Bool.and_true, Bool.true_and] using
    (((ha.join hg).join ht).join ((hf.join hu).join hq))

/-- Every choice of the six signs and every integer Euler characteristic occur
on a countable path-connected T₀ Alexandrov space. The total rational homology
is finite-dimensional for every choice. -/
theorem realize (a fg tf hg ht t₁ : Bool) (m : ℤ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ Countable X ∧ T0Space X ∧
      AlexandrovDiscrete X ∧ PathConnectedSpace X ∧ (AsphericalSpace X ↔ a = true) ∧
      (FinitelyGeneratedFundamentalGroupSpace X ↔ fg = true) ∧
      (TorsionFreeFundamentalGroupSpace X ↔ tf = true) ∧
      (FinitelyGeneratedHomologySpace X ↔ hg = true) ∧
      (TorsionFreeHomologySpace X ↔ ht = true) ∧ (TrivialFirstHomologySpace X ↔ t₁ = true) ∧
      FiniteRationalHomology X ∧ HasEuler X m := by
  obtain ⟨X, top, hc, ht₀, hd, hp, h⟩ := (all_signs a fg tf hg ht t₁).prescribe m
  exact ⟨X, top, hp.nonempty, hc, ht₀, hd, hp, h.aspherical, h.group_fg, h.group_tf,
    h.homology_fg, h.homology_tf, h.first, h.finiteRational, h.euler⟩

/-- Vanishing of Euler characteristic can in particular be prescribed as a seventh sign. -/
theorem seven (a fg tf hg ht t₁ z : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T0Space X ∧ AlexandrovDiscrete X ∧
      PathConnectedSpace X ∧ (AsphericalSpace X ↔ a = true) ∧
      (FinitelyGeneratedFundamentalGroupSpace X ↔ fg = true) ∧
      (TorsionFreeFundamentalGroupSpace X ↔ tf = true) ∧
      (FinitelyGeneratedHomologySpace X ↔ hg = true) ∧
      (TorsionFreeHomologySpace X ↔ ht = true) ∧ (TrivialFirstHomologySpace X ↔ t₁ = true) ∧
      (EulerCharacteristicZeroSpace X ↔ z = true) := by
  obtain ⟨X, top, _, hc, ht₀, hd, hp, ha, hg, ht, hf, hu, hq, _, he⟩ :=
    realize a fg tf hg ht t₁ (if z then 0 else 1)
  refine ⟨X, top, hc, ht₀, hd, hp, ha, hg, ht, hf, hu, hq, ?_⟩
  cases z
  · exact iff_of_false (fun h ↦ one_ne_zero (he.unique (hasEuler_zero_iff.mpr h)))
      Bool.false_ne_true
  · exact iff_of_true (hasEuler_zero_iff.mp he) rfl

end TopologyByExample.CoreHomotopy
