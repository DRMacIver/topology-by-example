/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerAdvance
import Mathlib.Topology.Piecewise

/-!
# Localising a move to a clopen set

Cutting a homeomorphism down to an invariant clopen set allows
the coordinates of a product to move simultaneously in one box.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X : Type} [TopologicalSpace X]

/-- A homeomorphism supported in a prescribed set, preserving a set of points. -/
def CanMove (H : Set X) (x y : X) (U : Set X) : Prop :=
  ∃ e : X ≃ₜ X, e x = y ∧ EqOn e id Uᶜ ∧ ∀ z, e z ∈ H ↔ z ∈ H

/-- A set admitting global moves between its points and local moves
in arbitrarily small clopen neighbourhoods. -/
structure Rich (H : Set X) : Prop where
  global : ∀ x ∈ H, ∀ y ∈ H, CanMove H x y univ
  local_move : ∀ x ∈ H, ∀ U ∈ 𝓝 x, ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U ∧
    ∀ y ∈ H, y ∈ V → CanMove H x y V

namespace CanMove

variable {H U : Set X} {x y : X}

theorem refl (H : Set X) (x : X) (U : Set X) : CanMove H x x U :=
  ⟨Homeomorph.refl _, rfl, fun _ _ ↦ rfl, fun _ ↦ Iff.rfl⟩

private theorem cancel [∀ z, Decidable (z ∈ U)] {e : X ≃ₜ X}
    (he : ∀ z, e z ∈ U ↔ z ∈ U) :
    LeftInverse (U.piecewise e.symm id) (U.piecewise e id) := by
  intro z
  by_cases hz : z ∈ U
  · rw [piecewise_eq_of_mem _ _ _ hz, piecewise_eq_of_mem _ _ _ ((he z).mpr hz)]
    exact e.symm_apply_apply z
  rw [piecewise_eq_of_notMem _ _ _ hz, id_eq, piecewise_eq_of_notMem _ _ _ hz, id_eq]

theorem restrict (hu : IsClopen U) (hx : x ∈ U) {e : X ≃ₜ X} (he : e x = y)
    (hm : ∀ z, e z ∈ U ↔ z ∈ U) (hh : ∀ z, e z ∈ H ↔ z ∈ H) :
    CanMove H x y U := by
  classical
  have hc (a : X ≃ₜ X) : Continuous (U.piecewise a id) :=
    continuous_piecewise (by simp [isClopen_iff_frontier_eq_empty.mp hu])
      a.continuous.continuousOn continuous_id.continuousOn
  have hi (z) : e.symm z ∈ U ↔ z ∈ U := by simpa using (hm (e.symm z)).symm
  let f : X ≃ₜ X := ⟨⟨_, _, cancel hm, cancel (e := e.symm) hi⟩, hc e, hc e.symm⟩
  refine ⟨f, ?_, fun z hz ↦ piecewise_eq_of_notMem _ _ _ hz, fun z ↦ ?_⟩
  · exact (piecewise_eq_of_mem _ _ _ hx).trans he
  change U.piecewise e id z ∈ H ↔ z ∈ H
  by_cases hz : z ∈ U <;> simp [piecewise, hz, hh]

end CanMove

end TopologyByExample.SplitPower
