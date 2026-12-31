/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Reflect
public import TopologyByExample.Forcing.LaverHitting.Model
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Small families catching tests on the Schreier family

Choose a ground-model coding of all admissible finite sets. The same coding
works in the extension since a finite set of natural numbers in the extension
is already a ground-model set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows StageReflect

/-- An injection of the Schreier family into ω for which catching countably
many tests reflects to subfamilies of size at most ℵ₁. -/
def Small (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ D ∈ V, Blocks D ∧ ∃ C ∈ V, IsInjection D ZFSet.omega C ∧
    ∀ F ∈ V, (∀ B ∈ F, B ⊆ ZFSet.omega) → (∀ B ∈ F, Joins D (decode D C B)) →
      CatchesRows V ZFSet.omega ZFSet.omega (rows D C) F →
        ∃ E ∈ V, E ⊆ F ∧ HasInjectionIn V E (aleph1In V) ∧
          CatchesRows V ZFSet.omega ZFSet.omega (rows D C) E

/-- The two bounds hold in the same Laver extension. -/
theorem small_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    Small (M.extend _ hG).carrier ∧ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨D, hd, h⟩ := exists_blocks M.carrier
  obtain ⟨C, hc, hi⟩ := h.countable hd
  have hs := ground_subset (S := laverIterSpec M) hG
  exact ⟨⟨D, hs hd, h, C, hs hc, hi, fun _ ↦ small_catching hCH hG hd hc h hi⟩,
    not_boundingNumberEqAleph1In_laver M hCH hG⟩

/-- A countable transitive model of the small subfamily principle and a bounding
number greater than ℵ₁. -/
theorem exists_ctm_small : ∃ V : CTM.{u},
    Small V.carrier ∧ ¬ BoundingNumberEqAleph1In V.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨_, small_laver M hCH hG⟩

end TopologyByExample.Forcing.LaverBlocks
