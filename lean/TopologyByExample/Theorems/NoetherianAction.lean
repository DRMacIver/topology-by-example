/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Sharp transitivity on Noetherian spaces

In a Noetherian T₁ space the complement of a point is both compact and open.
It follows that stabilisers are open in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NoetherianSpace X]
  [UniquelyHomogeneousSpace X]

/-- A sharply transitive action has discrete compact-open topology in this case. -/
theorem discreteHomeo_of_noetherian_unique :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    DiscreteTopology (X ≃ₜ X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine discreteTopology_iff_isOpen_singleton.mpr fun f ↦ ?_
  cases isEmpty_or_nonempty X with
  | inl h =>
    have he : ({f} : Set (X ≃ₜ X)) = univ := eq_univ_of_forall fun g ↦
      Homeomorph.ext fun x ↦ isEmptyElim x
    rw [he]
    exact isOpen_univ
  | inr h =>
    let x := Classical.arbitrary X
    have he : ({f} : Set (X ≃ₜ X)) =
        {g : X ≃ₜ X | MapsTo g ({x}ᶜ) ({f x}ᶜ)} := by
      ext g
      constructor
      · rintro (rfl : g = f) y hy
        exact fun e ↦ hy (g.injective e)
      · intro hg
        apply (UniquelyHomogeneousSpace.out x (f x)).unique _ rfl
        by_contra hn
        have hh : g.symm (f x) ≠ x := fun e ↦ hn ((congrArg g e.symm).trans (g.apply_symm_apply _))
        exact hg hh (g.apply_symm_apply _)
    rw [he]
    exact isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo
      (NoetherianSpace.isCompact ({x}ᶜ)) isClosed_singleton.isOpen_compl)

/-- Homeomorphism group operations are continuous because the group is discrete. -/
theorem compactOpen_of_noetherian_unique : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := discreteHomeo_of_noetherian_unique
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample
