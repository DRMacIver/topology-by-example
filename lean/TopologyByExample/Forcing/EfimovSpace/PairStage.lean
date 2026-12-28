/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Iteration

/-!
# Preserving the generated traces after a limit

The branch is in the model before the Cohen step. The ultrafilter chosen after
adding the Cohen bits therefore gives limits for covered sequences along this
branch. This suffices to carry its matrix through the Laver-Prikry stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.EfimovSpace

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {b : ZFSet.{u}}

/-- The Laver-Prikry forcing at a successor of a limit preserves the separation matrices. -/
theorem LimitPairs.preservesGenerated (hB : LimitPairs S B)
    (hG : IsGeneric (B.poset B.index_top) G) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hb : b ∈ aleph2In M.carrier) (hl : IsLim b) :
    PreservesGenerated S hG (succ_mem_aleph2In hb) := by
  obtain ⟨hg, U, hU, hu, k, hk, hcp⟩ := hB.exists_copy hG hCH hdia hb hl
  have hβ := succ_mem_aleph2In hb
  have hX := isGenExt_succ hG hβ hg
  have hH := exists_filter_succ hG hβ
  have hF := isAssignments_dual hU hu.ultra.nonempty (fun D hD ↦ (hu.ultra.infinite D hD).1)
    hu.ultra.directed
  have h1 := aleph1_st hG (B.index_succ hb)
  rw [← h1] at hX hH hcp
  obtain ⟨_, hX', hH'⟩ := hX.laver_copy hH hF hcp hk
  intro a ha s hs hsO W hgen hW hloc _ hc
  have hab : a ⊆ b := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h)
    (B.subset_of_mem (B.index_lt hb) ·)
  have hsb := st_mono hG (B.index_lt hb) (B.index_of_mem (B.index_succ hb) ha) hab hs
  have ha := hu.data_alternatives hG hb hl hsO (ZFSet.empty_subset _) hsb (empty_mem _)
  rw [← h1] at hgen
  exact hc.laver_of_positive hW hloc hF (hc.positive_dual hW hgen hu.ultra ha) hX' hH'

end TopologyByExample.IndependentSplitting
