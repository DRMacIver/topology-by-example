/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalSections
public import Mathlib.Topology.Homotopy.Equiv

/-!
# Detecting homotopy sections after a change of model

A section after passing to a homotopy equivalent target gives a homotopy section
before the change. It yields an actual group section for the induced map on fundamental
groups at the given base point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A split map in a model of the target gives a section up to homotopy in the
original target. -/
theorem homotopySection_of_equiv (p : C(X, Y)) (e : ContinuousMap.HomotopyEquiv Y Z)
    (s : C(Z, X)) (h : LeftInverse (e.toFun.comp p) s) :
    (p.comp (s.comp e.toFun)).Homotopic (ContinuousMap.id Y) := by
  have hd : e.toFun.comp (p.comp s) = ContinuousMap.id Z := ContinuousMap.ext h
  have hi : (p.comp s).Homotopic e.invFun := by
    have ht := e.left_inv.symm.comp (ContinuousMap.Homotopic.refl (p.comp s))
    rw [ContinuousMap.comp_assoc, hd] at ht
    exact ht
  exact (hi.comp (ContinuousMap.Homotopic.refl e.toFun)).trans e.left_inv

namespace FundamentalSections

/-- A homotopy section splits the map induced on fundamental groups,
with the specified image point as base point in the target. -/
theorem exists_rightInverse [PathConnectedSpace X] {r : C(X, Y)} {s : C(Y, X)}
    (h : (r.comp s).Homotopic (ContinuousMap.id Y)) (x : X) :
    ∃ t : FundamentalGroup Y (r x) →* FundamentalGroup X x,
      LeftInverse (FundamentalGroup.map r x) t := by
  obtain ⟨e, he⟩ := split h x (r x)
  exact ⟨(lift s x (r x)).comp e.toMonoidHom, fun a ↦ e.injective (he (e a))⟩

end FundamentalSections

end TopologyByExample
