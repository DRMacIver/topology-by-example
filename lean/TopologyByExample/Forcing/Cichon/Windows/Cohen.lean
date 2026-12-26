/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Memory
public import TopologyByExample.Forcing.Cichon.Preparation.Fresh
public import TopologyByExample.Forcing.Cichon.Preparation.Extensional

/-!
# When a new coordinate is indispensable

A Cohen coordinate cannot be deleted while retaining its real. If a
second name has no need for this coordinate then the Cohen real escapes
its bound for each of the four relational systems.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

variable {E} {i : I} (c : E.Cohen i)

namespace Cohen

/-- The real read in the whole iteration. -/
def full (c : E.Cohen i) : RealName (E.Val ⊤) :=
  c.read (show i ∈ (⊤ : Window d) from trivial)

theorem memory_full : E.memory c.full = d.through i := by
  apply le_antisymm
  · have hi : i ∈ d.through i := Set.mem_insert _ _
    exact E.memory_le.mpr ⟨c.read hi, c.map_read le_top hi⟩
  · apply Window.through_le
    by_contra hn
    have h := c.different le_top hn (show i ∈ (⊤ : Window d) from trivial)
      (readReal (le_refl (E.memory c.full)))
    rw [map_readReal] at h
    exact top_ne_bot ((realEq_refl c.full).symm.trans h)

theorem available_iff :
    (∃ y : RealName (E.Val s), mapReal (E.emb le_top) y = c.full) ↔ i ∈ s := by
  rw [← E.memory_le, c.memory_full]
  exact ⟨fun h => h (Set.mem_insert _ _), Window.through_le⟩

theorem escape_of_not_mem (x : RealName (E.Val ⊤)) (h : i ∉ E.memory x) (j : Fin 4) :
    escape j c.full x := by
  have hf := c.fresh le_top h (show i ∈ (⊤ : Window d) from trivial) j
    (readReal (le_refl (E.memory x)))
  rw [map_readReal] at hf
  exact hf

end Cohen

end Engine

end TopologyByExample.Forcing.Preparation
