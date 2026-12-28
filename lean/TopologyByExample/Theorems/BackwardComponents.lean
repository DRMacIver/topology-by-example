/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenIterates
public import Mathlib.Topology.Connected.Basic
import Mathlib.Data.Set.Finite.Lattice

/-!
# Many components near a point approached by every backward orbit

Suppose an open continuous map has a completely invariant set inside
a compact space. If the set has infinitely many components then every
neighbourhood of a point in the closure of every backward orbit in
the compact space meets infinitely many components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S K V : Set X} {f : X → X}

/-- In a completely invariant set, the image of a region meeting
only finitely many components still meets only finitely many components. -/
theorem finite_components_inter_image (hf : Continuous f) (he : f ⁻¹' S = S)
    (h : (connectedComponentIn S '' (S ∩ V)).Finite) :
    (connectedComponentIn S '' (S ∩ f '' V)).Finite := by
  let G (A : Set X) := connectedComponentIn S '' (f '' A)
  have hu : (⋃ A ∈ connectedComponentIn S '' (S ∩ V), G A).Finite := by
    apply h.biUnion
    rintro _ ⟨x, hx, rfl⟩
    apply (finite_singleton (connectedComponentIn S (f x))).subset
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    have hsub : f '' S ⊆ S := image_subset_iff.mpr he.ge
    have hmem := connectedComponentIn_mono _ hsub
      (hf.continuousOn.mapsTo_connectedComponentIn hx.1 hy)
    exact (connectedComponentIn_eq hmem).symm
  refine hu.subset ?_
  rintro _ ⟨_, ⟨hx, x, hv, rfl⟩, rfl⟩
  have hm : x ∈ S := he.le hx
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ (show x ∈ S ∩ V from ⟨hm, hv⟩),
    mem_image_of_mem _ (mem_image_of_mem _ (mem_connectedComponentIn hm))⟩

/-- Infinitely many components must accumulate at every point reached
in the closure of all backward orbits from a compact containing set. -/
theorem infinite_components_near_of_backwardSaturation (hf : Continuous f)
    (ho : IsOpenMap f) (he : f ⁻¹' S = S) (hk : IsCompact K) (hs : S ⊆ K)
    (hi : (connectedComponentIn S '' S).Infinite)
    {x : X} (hx : ∀ y ∈ K, x ∈ closure (backwardSaturation f {y})) (hv : V ∈ 𝓝 x) :
    (connectedComponentIn S '' (S ∩ V)).Infinite := by
  intro h
  obtain ⟨I, hI⟩ := exists_finite_cover_by_iterates ho hk hx hv
  have hfin (n : ℕ) : (connectedComponentIn S '' (S ∩ f^[n] '' V)).Finite :=
    finite_components_inter_image (hf.iterate n) (preimage_iterate_of_preimage_eq he n) h
  apply hi
  refine (I.finite_toSet.biUnion (fun i _ ↦ hfin i)).subset ?_
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨n, hn, hym⟩ := mem_iUnion₂.mp (hI (hs hy))
  exact mem_iUnion₂.mpr ⟨n, hn, mem_image_of_mem _ ⟨hy, hym⟩⟩

end TopologyByExample
