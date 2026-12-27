/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanPairs

/-!
# The weakly uniform basis condition

The condition can be checked one pair at a time. In a transversal
fan it follows from the finite bound on intersections of selected
transversals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

variable {X : Type*}

/-- An infinite collection of distinct sets through a point meets
in that point alone. -/
def WeaklyUniform (B : Set (Set X)) : Prop :=
  ∀ (x : X) (H : Set (Set X)), H ⊆ B → H.Infinite → (∀ U ∈ H, x ∈ U) → ⋂₀ H = {x}

theorem weaklyUniform_iff (B : Set (Set X)) :
    WeaklyUniform B ↔ ∀ x y : X, x ≠ y → {U ∈ B | x ∈ U ∧ y ∈ U}.Finite := by
  constructor
  · intro h x y hne
    by_contra hinf
    let H := {U ∈ B | x ∈ U ∧ y ∈ U}
    have hy : y ∈ ⋂₀ H := mem_sInter.mpr fun _ hu ↦ hu.2.2
    rw [h x H (fun _ hu ↦ hu.1) hinf (fun _ hu ↦ hu.2.1)] at hy
    exact hne (mem_singleton_iff.mp hy).symm
  intro h x H hs hi hx
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (mem_sInter.mpr hx))
  intro y hy
  by_contra hn
  exact hi ((h y x hn).subset fun U hu ↦ ⟨hs hu, mem_sInter.mp hy U hu, hx _ hu⟩)

theorem Data.Sharp.weaklyUniform {K : Type} {M : Data K} (h : M.Sharp) :
    WeaklyUniform M.basis :=
  (weaklyUniform_iff _).mpr h.basis

end TopologyByExample.TransversalFans
