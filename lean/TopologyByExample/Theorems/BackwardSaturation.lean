/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NestedPreimages

/-!
# The set of points eventually entering a region

An open and closed self-map pulls a preconnected set back to
preconnected sets at every depth if a single point with preconnected
fibre stays in the set forever. Since the pullbacks all contain
that point, their union is preconnected. This also applies when
the initial region is not forward invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Bornology

namespace TopologyByExample

variable {X : Type*} {f : X → X} {s t : Set X} {x : X}

/-- The points eventually entering a specified region, including time zero. -/
def backwardSaturation (f : X → X) (s : Set X) : Set X :=
  ⋃ n : ℕ, f^[n] ⁻¹' s

/-- Entry at some finite time characterises the backward saturation. -/
theorem mem_backwardSaturation :
    x ∈ backwardSaturation f s ↔ ∃ n : ℕ, f^[n] x ∈ s :=
  mem_iUnion

/-- The backward saturation includes the original region. -/
theorem subset_backwardSaturation (f : X → X) (s : Set X) : s ⊆ backwardSaturation f s :=
  fun _ h ↦ mem_backwardSaturation.mpr ⟨0, h⟩

/-- Taking the backward saturation preserves inclusions. -/
theorem backwardSaturation_mono (f : X → X) (h : s ⊆ t) :
    backwardSaturation f s ⊆ backwardSaturation f t :=
  iUnion_mono fun _ ↦ preimage_mono h

/-- Taking further preimages adds no new points. -/
theorem backwardSaturation_subset_of_subset (h : s ⊆ backwardSaturation f t) :
    backwardSaturation f s ⊆ backwardSaturation f t := by
  intro x hx
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hx
  obtain ⟨m, hm⟩ := mem_backwardSaturation.mp (h hn)
  exact mem_backwardSaturation.mpr ⟨m + n, by rw [iterate_add_apply]; exact hm⟩

/-- A point entering the bounded orbit set already has bounded orbit. -/
theorem backwardSaturation_subset_boundedOrbitSet [Bornology X] (h : s ⊆ boundedOrbitSet f) :
    backwardSaturation f s ⊆ boundedOrbitSet f := by
  intro x hx
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hx
  exact (iterate_mem_boundedOrbitSet_iff n).mp (h hn)

variable [TopologicalSpace X]

/-- For continuous dynamics the backward saturation of an open set is open. -/
theorem isOpen_backwardSaturation (hf : Continuous f) (hs : IsOpen s) :
    IsOpen (backwardSaturation f s) :=
  isOpen_iUnion fun n ↦ hs.preimage (hf.iterate n)

/-- An orbit staying inside a region and starting at a point with preconnected
fibre ensures that the full backward saturation is connected. -/
theorem isConnected_backwardSaturation (ho : IsOpenMap f) (hc : IsClosedMap f)
    (hs : IsPreconnected s) (hy : ∀ n : ℕ, f^[n] x ∈ s)
    (h : IsPreconnected (f ⁻¹' {x})) : IsConnected (backwardSaturation f s) :=
  ⟨⟨x, mem_backwardSaturation.mpr ⟨0, hy 0⟩⟩,
    isPreconnected_iUnion ⟨x, mem_iInter.mpr hy⟩
      (fun _ ↦ isPreconnected_iterate_preimage ho hc hs h fun k _ ↦ hy k)⟩

end TopologyByExample
