/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# The two levels of the Khalimsky line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.KhalimskyLine

private theorem successor_in {x : KhalimskyLine} {s : Set KhalimskyLine}
    (hx : x ∈ cbDerivedSet s) : ∃ y ∈ s, x < y := by
  obtain ⟨y, hy, hys, hne⟩ := mem_closure_iff.mp hx.2 (Ici x) (isOpen_Ici x) self_mem_Ici
  exact ⟨y, hys, lt_of_le_of_ne hy (Ne.symm hne)⟩

/-- No two successive strict steps exist in the zigzag order. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace KhalimskyLine := by
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := successor_in hx
  obtain ⟨z, _, hyz⟩ := successor_in hy
  rw [lt_def] at hxy hyz
  omega

end TopologyByExample.KhalimskyLine
