/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Memory
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# The least window of a family of names

Join the memories of the individual names. In every window above this join
there is a unique family with the prescribed image. These families have the
same cardinality and agree under the embeddings, before any choice of generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine

open Cardinal

variable {I L : Type u} [Zero L] {d : Layout I} {v w : Window d} (E : Engine d L)

/-- The smallest window containing all the names in a family. -/
def familyMemory (s : Set (RealName (E.Val ⊤))) : Window d := ⨆ x : s, E.memory x.val

theorem familyMemory_le {s : Set (RealName (E.Val ⊤))} :
    E.familyMemory s ≤ v ↔ s ⊆ Set.range (mapReal (E.emb (show v ≤ ⊤ from le_top))) :=
  ⟨fun h x hx => E.memory_le.mp (iSup_le_iff.mp h ⟨x, hx⟩),
    fun h => iSup_le fun x => E.memory_le.mpr (h x.property)⟩

variable {E} {s : Set (RealName (E.Val ⊤))}

/-- The family read in a window containing its memory. -/
def readFamily (_h : E.familyMemory s ≤ v) : Set (RealName (E.Val v)) :=
  mapReal (E.emb le_top) ⁻¹' s

theorem map_readFamily (h : E.familyMemory s ≤ v) :
    mapReal (E.emb le_top) '' readFamily h = s :=
  Set.image_preimage_eq_of_subset (E.familyMemory_le.mp h)

theorem readFamily_unique (h : E.familyMemory s ≤ v) (t : Set (RealName (E.Val v)))
    (ht : mapReal (E.emb le_top) '' t = s) : t = readFamily h :=
  (mapReal_injective (E.emb_injective (show v ≤ ⊤ from le_top))).image_injective
    (ht.trans (map_readFamily h).symm)

theorem familyMemory_le_iff_unique :
    E.familyMemory s ≤ v ↔ ∃! t : Set (RealName (E.Val v)), mapReal (E.emb le_top) '' t = s := by
  refine ⟨fun h => ⟨readFamily h, map_readFamily h, readFamily_unique h⟩, ?_⟩
  rintro ⟨t, rfl, -⟩
  exact E.familyMemory_le.mpr (Set.image_subset_range _ _)

theorem mk_readFamily (h : E.familyMemory s ≤ v) : #(readFamily h) = #s := by
  have he := mk_image_eq (s := readFamily h) (mapReal_injective
    (E.emb_injective (show v ≤ ⊤ from le_top)))
  rw [map_readFamily] at he
  exact he.symm

theorem readFamily_mono (h : E.familyMemory s ≤ v) (e : v ≤ w) :
    mapReal (E.emb e) '' readFamily h = readFamily (h.trans e) := by
  apply readFamily_unique
  rw [Set.image_image]
  have he : (fun x => mapReal (E.emb (show w ≤ ⊤ from le_top)) (mapReal (E.emb e) x)) =
      mapReal (E.emb le_top) := by
    funext x
    rw [← mapReal_comp, show (E.emb (show w ≤ ⊤ from le_top)).comp (E.emb e) = E.emb le_top
      from CompleteLatticeHom.ext (E.emb_emb e le_top)]
  rw [he, map_readFamily]

end TopologyByExample.Forcing.Preparation.Engine
