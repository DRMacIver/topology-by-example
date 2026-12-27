/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Support
public import TopologyByExample.Theorems.CellLike.PosetFaces

/-!
# Finite skeleta of order complexes

A point of the k-vertex skeleton is a barycentric vector
carried by a chain of at most k vertices. The skeleta are
compact and recognition only requires inspection of the
actual support.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights

/-- The points of an order complex carried by at most k vertices. -/
def Cells (P : Type) [PartialOrder P] [Fintype P] (k : ℕ) : Set (Weights P) :=
  {x | ∃ s, Flags.Face s ∧ s.card ≤ k ∧ On s x}

namespace Cells

variable {P : Type} [PartialOrder P] [Fintype P] {k l : ℕ} {s : Finset P} {x : Weights P}

theorem from_skel (hs : Flags.Face s) (hx : x ∈ Skel k s) : x ∈ Cells P k := by
  obtain ⟨u, hu, hc, h⟩ := hx
  exact ⟨u, hs.mono hu, hc, h⟩

theorem recognize : x ∈ Cells P k ↔
    Flags.Face (body x) ∧ (body x).card ≤ k ∧ On (body x) x := by
  constructor
  · rintro ⟨s, hs, hc, h⟩
    exact ⟨hs.mono h.body_subset, (Finset.card_le_card h.body_subset).trans hc, h.body_on⟩
  · exact fun h ↦ ⟨_, h⟩

theorem face (hx : x ∈ Cells P k) : Flags.Face (body x) := (recognize.mp hx).1

theorem card (hx : x ∈ Cells P k) : (body x).card ≤ k := (recognize.mp hx).2.1

theorem body_on (hx : x ∈ Cells P k) : On (body x) x := (recognize.mp hx).2.2

theorem nonempty (hx : x ∈ Cells P k) : (body x).Nonempty := (body_on hx).body_nonempty

theorem mono (h : k ≤ l) : Cells P k ⊆ Cells P l :=
  fun _ hx ↦ recognize.mpr ⟨face hx, (card hx).trans h, body_on hx⟩

theorem zero (P : Type) [PartialOrder P] [Fintype P] : Cells P 0 = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  intro x h
  exact (Finset.card_pos.mpr (nonempty h)).not_ge (card h)

theorem compact (P : Type) [PartialOrder P] [Fintype P] (k : ℕ) : IsCompact (Cells P k) := by
  classical
  have e : Cells P k = ⋃ s : {s : Finset P // Flags.Face s ∧ s.card ≤ k}, {x | On s.val x} := by
    ext x
    rw [Set.mem_iUnion]
    exact ⟨fun ⟨s, h, hc, hx⟩ ↦ ⟨⟨s, h, hc⟩, hx⟩,
      fun ⟨s, hx⟩ ↦ ⟨s.val, s.property.1, s.property.2, hx⟩⟩
  rw [e]
  exact isCompact_iUnion fun _ ↦ isCompact_on _

end Cells

end TopologyByExample.CellLike
