/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Descent
public import TopologyByExample.Forcing.Cichon.Windows.Intersection

/-!
# The least window of a real name

A Boolean name can be read in exactly the windows above a least
one. When passing from this window to a larger one, its unique
descents agree under the actual complete embedding. All these
claims concern names before choosing a generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

/-- The coordinates needed for a single Boolean value, including their memory. -/
def needed (a : E.Val ⊤) : Window d := sInf {s | a ∈ E.image s}

theorem needed_le {a : E.Val ⊤} : E.needed a ≤ s ↔ a ∈ E.image s := by
  have h : a ∈ E.image (E.needed a) := mem_image_sInf.mpr fun _ ha => ha
  exact ⟨fun hs => image_mono hs h, fun ha => sInf_le (show s ∈ {t | a ∈ E.image t} from ha)⟩

/-- The smallest window from which an entire real name can be read. -/
def memory (x : RealName (E.Val ⊤)) : Window d := ⨆ n, ⨆ k, E.needed ((x n).val k)

theorem memory_le {x : RealName (E.Val ⊤)} :
    E.memory x ≤ s ↔ ∃ y : RealName (E.Val s), mapReal (E.emb le_top) y = x := by
  change _ ↔ x ∈ Set.range (mapReal (E.emb (show s ≤ ⊤ from le_top)))
  rw [mem_range_mapReal (E.emb_injective _)]
  simp only [memory, iSup_le_iff, needed_le]
  rfl

variable {E} {x : RealName (E.Val ⊤)}

/-- Read a name inside any window containing its memory. -/
def readReal (h : E.memory x ≤ s) : RealName (E.Val s) := (E.memory_le.mp h).choose

theorem map_readReal (h : E.memory x ≤ s) : mapReal (E.emb le_top) (readReal h) = x :=
  (E.memory_le.mp h).choose_spec

theorem readReal_unique (h : E.memory x ≤ s) (y : RealName (E.Val s))
    (hy : mapReal (E.emb le_top) y = x) : y = readReal h :=
  mapReal_injective (E.emb_injective (show s ≤ ⊤ from le_top))
    (hy.trans (map_readReal h).symm)

theorem readReal_mono (h : E.memory x ≤ s) (e : s ≤ t) :
    mapReal (E.emb e) (readReal h) = readReal (h.trans e) := by
  apply readReal_unique
  rw [← mapReal_comp, show (E.emb (show t ≤ ⊤ from le_top)).comp (E.emb e) = E.emb le_top
      from CompleteLatticeHom.ext (E.emb_emb e le_top), map_readReal]

theorem memory_le_iff_unique :
    E.memory x ≤ s ↔ ∃! y : RealName (E.Val s), mapReal (E.emb le_top) y = x :=
  ⟨fun h => ⟨readReal h, map_readReal h, readReal_unique h⟩,
    fun h => E.memory_le.mpr h.exists⟩

end Engine

end TopologyByExample.Forcing.Preparation
