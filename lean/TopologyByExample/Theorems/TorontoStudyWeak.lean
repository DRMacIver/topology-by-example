/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
import Mathlib.Tactic.TypeStar

/-!
# Weak quasi-minimality and the Toronto property

We use the terminology of Matthews and McMaster (1994). A weakly
quasi-minimal space embeds in every equicardinal subspace. In the
presence of an equicardinal Toronto subspace this forces the Toronto
property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space is weakly quasi-minimal if every equicardinal subset contains
an embedded copy of the whole space. -/
@[expose] public def WeaklyQuasiMinimal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, #X ≤ #A → ∃ f : X → X, IsEmbedding f ∧ range f ⊆ A

/-- A Toronto space is weakly quasi-minimal. -/
public theorem TorontoSpace.weaklyQuasiMinimal [TorontoSpace X] : WeaklyQuasiMinimal X := by
  intro A h
  obtain ⟨e⟩ := TorontoSpace.out A (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))
  refine ⟨Subtype.val ∘ e, IsEmbedding.subtypeVal.comp e.isEmbedding, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact (e x).property

/-- A space that embeds into an equicardinal Toronto space is Toronto. -/
public theorem TorontoSpace.of_embedding_of_mk [TorontoSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (h : #Y ≤ #X) : TorontoSpace X := by
  obtain ⟨e⟩ := TorontoSpace.out (range f)
    (Cardinal.eq.mp (le_antisymm (h.trans (mk_range_eq f hf.injective).ge) (mk_set_le _)))
  exact (TorontoSpace.invariant (e.trans hf.toHomeomorph.symm)).mp inferInstance

/-- An equicardinal Toronto subspace suffices for the converse from
weak quasi-minimality to the Toronto property. -/
public theorem WeaklyQuasiMinimal.toronto_of_subset (h : WeaklyQuasiMinimal X)
    {s : Set X} (hs : #X ≤ #s) (ht : TorontoSpace s) : TorontoSpace X := by
  obtain ⟨f, hf, hr⟩ := h s hs
  let g : X → s := fun x ↦ ⟨f x, hr (mem_range_self x)⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp hf
  exact TorontoSpace.of_embedding_of_mk hg (mk_set_le s)

end TopologyByExample
