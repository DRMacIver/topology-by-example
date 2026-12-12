/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Path
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points and H-space structures on a rigid puncture

If every continuous self-map is constant or the identity, a nonempty space has
the fixed-point property. On a totally path disconnected space the homotopy unit
of an H-space would be a strict unit. Left and right multiplication by points
other than that unit must be constant, with incompatible values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]
  (h : ∀ f : X → X, Continuous f → (∀ x y, f x = f y) ∨ f = id)

include h

/-- Constant maps fix their values and the identity fixes every point. -/
theorem fixedPointProperty_of_constant_or_id [Nonempty X] : FixedPointProperty X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun f hf ↦ ?_⟩
  rcases h f hf with hc | rfl
  · exact ⟨f x, hc (f x) x⟩
  · exact ⟨x, rfl⟩

/-- No nontrivial totally path disconnected space whose nonconstant continuous
self-maps are identities can be an H-space. -/
theorem not_admitsHSpaceStructure_of_constant_or_id [Nontrivial X]
    [TotallyPathDisconnectedSpace X] : ¬AdmitsHSpaceStructure X := by
  classical
  intro hX
  obtain ⟨H⟩ := hX.out
  obtain ⟨x, hx⟩ := exists_ne H.e
  have : Infinite X := by
    refine ⟨fun hfin ↦ ?_⟩
    let f : X → X := fun y ↦ if y = H.e then x else H.e
    obtain ⟨y, hy⟩ := (fixedPointProperty_of_constant_or_id h).out f continuous_of_discreteTopology
    by_cases he : y = H.e
    · exact hx (by simpa [f, he] using hy)
    · exact he (by simpa [f, he] using hy.symm)
  obtain ⟨y, hy⟩ := ((Set.finite_singleton H.e).insert x).exists_notMem
  have hl : H.hmul (x, H.e) = x :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.hmulE.toHomotopy.evalAt x⟩
  have hr : H.hmul (H.e, y) = y :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.eHmul.toHomotopy.evalAt y⟩
  have he : H.hmul (x, y) = x := by
    rcases h (fun z ↦ H.hmul (x, z))
        (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) with hc | hi
    · exact (hc y H.e).trans hl
    · exact (hx (hl.symm.trans (congrFun hi H.e))).elim
  rcases h (fun z ↦ H.hmul (z, y))
      (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) with hc | hi
  · exact hy (Or.inl (hr.symm.trans ((hc H.e x).trans he)))
  · exact hy (Or.inr (hr.symm.trans (congrFun hi H.e)))

end TopologyByExample.VanMill
