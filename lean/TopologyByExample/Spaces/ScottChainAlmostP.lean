/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces

/-!
# A Scott chain failing the almost P condition

The successive tails of the chain meet in a nonisolated singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.NatTopScottSpace

/-- The Scott topology of ω + 1 fails the almost P condition. -/
theorem not_almostP : ¬ AlmostPSpace NatTopScottSpace := by
  intro h
  let U (n : ℕ) := {x : NatTopScottSpace | (n : WithTop ℕ) ≤ x.val}
  have ho (n : ℕ) : IsOpen (U n) := isOpen_iff.mpr (Or.inr ⟨n, rfl⟩)
  have hn : (⋂ n, U n).Nonempty :=
    ⟨⟨⊤⟩, mem_iInter.mpr fun n ↦ (show (n : WithTop ℕ) ≤ ⊤ from le_top)⟩
  have he := h _ (IsGδ.iInter_of_isOpen ho) hn
  obtain ⟨n, hn⟩ := (isOpen_iff.mp isOpen_interior).resolve_left he.ne_empty
  have hx : (⟨n⟩ : NatTopScottSpace) ∈ interior (⋂ n, U n) :=
    hn.symm ▸ (show (n : WithTop ℕ) ≤ n from le_rfl)
  have ht : ((n + 1 : ℕ) : WithTop ℕ) ≤ n := mem_iInter.mp (interior_subset hx) (n + 1)
  exact Nat.not_succ_le_self n (Nat.cast_le.mp ht)

end TopologyByExample.NatTopScottSpace
