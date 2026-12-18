/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# An extension by private leaves and shared isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Each original point has its own isolated leaf and shares all hubs. -/
inductive SharedExtension (X : Type*)
  | base (x : X)
  | leaf (x : X)
  | hub (n : ℕ)

namespace SharedExtension

variable {X : Type*} [TopologicalSpace X]

instance : TopologicalSpace (SharedExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x, base x ∈ U → leaf x ∈ U ∧ ∀ n, hub n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨trivial, fun _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun x hx ↦
    ⟨⟨(h.2 x hx.1).1, (k.2 x hx.2).1⟩, fun n ↦ ⟨(h.2 x hx.1).2 n, (k.2 x hx.2).2 n⟩⟩⟩
  isOpen_sUnion F h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro x ⟨U, hu, hx⟩
    exact ⟨⟨U, hu, ((h U hu).2 x hx).1⟩, fun n ↦ ⟨U, hu, ((h U hu).2 x hx).2 n⟩⟩

/-- Adjoin the leaves over a set and all hubs. -/
def expand (S : Set X) : Set (SharedExtension X) :=
  {z | match z with
       | base x | leaf x => x ∈ S
       | hub _ => True}

/-- Expansion preserves openness. -/
theorem open_expand {S : Set X} (h : IsOpen S) : IsOpen (expand S) :=
  ⟨h, fun _ hx ↦ ⟨hx, fun _ ↦ trivial⟩⟩

/-- Hubs are isolated. -/
theorem open_hub (n : ℕ) : IsOpen ({hub n} : Set (SharedExtension X)) := by
  constructor
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  simp

/-- Leaves are isolated. -/
theorem open_leaf (x : X) : IsOpen ({leaf x} : Set (SharedExtension X)) := by
  constructor
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  simp

/-- The original copy is a closed subspace. -/
theorem embedding : IsClosedEmbedding (base : X → SharedExtension X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ base.inj h⟩, isOpen_compl_iff.mp ?_⟩
  · refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
    rw [isOpen_induced_iff]
    exact ⟨fun h ↦ ⟨expand S, open_expand h, rfl⟩, by rintro ⟨U, h, rfl⟩; exact h.1⟩
  constructor
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  simp

end SharedExtension
end TopologyByExample
