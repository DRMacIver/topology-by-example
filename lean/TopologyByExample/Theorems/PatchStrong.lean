/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnchorCover
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PatchCone
import Mathlib.Topology.Separation.GDelta

/-!
# Strong connectedness of anchored extensions and mapping cones

On an anchored extension, a continuous real function differs from its value
at the anchor on at most countably many points of the original space.
On the cone of a surjection, every point is linked to the apex by at most
two specialisations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X]

namespace Anchor

/-- The continuous real image of the original space is countable and
preconnected, so it consists of the value at the anchor alone. -/
theorem stronglyConnected (o : X) [SecondCountableTopology X] [PreconnectedSpace X] :
    StronglyConnectedSpace (Space o) := by
  refine ⟨fun f x y ↦ ?_⟩
  let g : X → ℝ := f ∘ old o
  have hg : Continuous g := f.continuous.comp (old_embedding o).continuous
  have he (z : Space o) : g (down o z) = f z := ((specializes o z).map f.continuous).eq
  have hc : (g ⁻¹' {g o})ᶜ.Countable := by
    obtain ⟨U, hu, h⟩ := isGδ_iff_eq_iInter_nat.mp (IsGδ.singleton (g o))
    rw [h, preimage_iInter, compl_iInter]
    refine countable_iUnion fun n ↦ countable_complement o ((hu n).preimage f.continuous) ?_
    intro D
    change f (tip o D) ∈ U n
    rw [← he, down_tip]
    exact mem_iInter.mp (show g o ∈ ⋂ n, U n by rw [← h]; exact rfl) n
  have hr : (range g).Countable := by
    refine ((hc.image g).insert (g o)).mono ?_
    rintro _ ⟨a, rfl⟩
    by_cases h : g a = g o
    · exact .inl h
    · exact .inr ⟨a, h, rfl⟩
  rw [← he x, ← he y]
  exact hr.isTotallyDisconnected _ subset_rfl (isPreconnected_range hg)
    (mem_range_self _) (mem_range_self _)

end Anchor

namespace PatchCone

variable {E : Type} [TopologicalSpace E] (f : C(E, X))

/-- A bridge point forces its image and the apex to agree under every
continuous real function. -/
theorem stronglyConnected_of_surjective (hf : Function.Surjective f) :
    StronglyConnectedSpace (Space f) := by
  refine ⟨fun g x y ↦ ?_⟩
  have hb (e : E) : g (bridge f e) = g (apex f) := ((bridge_apex f e).map g.continuous).eq
  have he : ∀ z : Space f, g z = g (apex f) := by
    rintro (_ | (a | e))
    · rfl
    · obtain ⟨e, rfl⟩ := hf a
      exact ((bridge_base f e).map g.continuous).eq.symm.trans (hb e)
    · exact hb e
  exact (he x).trans (he y).symm

/-- Local sections supply a bridge point above each base point. -/
theorem stronglyConnected (hf : Sections f) : StronglyConnectedSpace (Space f) := by
  apply stronglyConnected_of_surjective
  intro x
  obtain ⟨T, _, hx, s, hs⟩ := hf x
  exact ⟨s ⟨x, hx⟩, hs _⟩

end PatchCone

end TopologyByExample
