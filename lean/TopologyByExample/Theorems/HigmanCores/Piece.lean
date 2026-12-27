/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.FirstCrown
public import TopologyByExample.Theorems.HigmanCores.SecondCrown
public import TopologyByExample.Theorems.HigmanCores.ThirdCrown
public import TopologyByExample.Theorems.HigmanCores.FourthCrown

/-!
# The forty modified wings and their identifications

The representatives are indexed by edge position within one of
the four crowns. Each gives precisely the indicated suborder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

variable (i : Fin 40)

theorem align_ok : align i.val = true := by
  by_cases h : i.val < 10
  · exact natAll_sound first_crown _ h
  by_cases h' : i.val < 20
  · exact (Nat.sub_add_cancel (by omega : 10 ≤ i.val)) ▸
      natAll_sound second_crown (i.val - 10) (by omega)
  by_cases h'' : i.val < 30
  · exact (Nat.sub_add_cancel (by omega : 20 ≤ i.val)) ▸
      natAll_sound third_crown (i.val - 20) (by omega)
  exact (Nat.sub_add_cancel (by omega : 30 ≤ i.val)) ▸
    natAll_sound fourth_crown (i.val - 30) (by omega)

/-- The first wing in a core is the representative for the edge position. -/
noncomputable def firstIso : (wing (position i)).Space ≃o Piece i first :=
  Table.iso (t := rotate i.val) (align_ok i)

theorem piece_mem {s : Side} {x : ambient.Space} :
    x ∈ carrier (keep i.val &&& s.piece) ↔ x ∈ carrier (keep i.val) ∧ x ∈ carrier s.piece := by
  change (keep i.val &&& s.piece).testBit x.val = true ↔ _
  rw [Nat.testBit_and, Bool.and_eq_true]
  rfl

/-- Inclusion of the wing in the core. -/
def includePiece {s : Side} (x : Piece i s) : Core i :=
  ⟨x.val, ((piece_mem i).mp x.property).1⟩

theorem mem_piece {s : Side} (x : Piece i s) : x.val ∈ carrier s.piece :=
  ((piece_mem i).mp x.property).2

end TopologyByExample.FinitePoset.HigmanCores
