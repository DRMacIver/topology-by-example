/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Iteration

/-!
# Preserving the generated traces after a limit

The ultrafilter chosen after adding the Cohen bits gives limits for covered
sequences along branches from before the Cohen step. We isolate the positive
column test needed to carry each matrix through the Laver-Prikry stage,
so that the ultrafilter may come from a smaller model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.EfimovSpace

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {b : ZFSet.{u}}

/-- A copy of the dual order preserves the generated traces if their covered matrices
have positive columns. The base need only decide the reals of `V`. -/
theorem IsUltraBase.preservesGenerated {V : Set ZFSet.{u}} {U k : ZFSet.{u}}
    (hu : IsUltraBase V U) (hG : IsGeneric (B.poset B.index_top) G)
    (hb : b ∈ aleph2In M.carrier) (hg : B.Good (insert b b))
    (hU : U ∈ St hG (B.index_succ hb)) (hk : k ∈ St hG (B.index_succ hb))
    (hcp : Avoid.IsCopy (Tower.dual (St hG (B.index_succ hb)) U)
      (B.rel (succ_mem_aleph2In hb) (B.res G (insert b b))) (aleph1In M.carrier) k)
    (hpos : ∀ s ∈ St hG (B.index_lt hb), s ⊆ aleph1In M.carrier →
      let N := St hG (B.index_succ hb)
      ∀ W ∈ N, ColumnCover N W → (∀ d ∈ aleph1In N,
        GeneratedTrace (aleph1In N) S.e (dataSet M S.d S.c (gs (G := G) B.index_top) s ∅)
          d {γ | ZFSet.pair d γ ∈ W}) → PositiveColumns N W (dualIdeal N U)) :
    PreservesGenerated S hG (succ_mem_aleph2In hb) := by
  have hβ := succ_mem_aleph2In hb
  have hX := isGenExt_succ hG hβ hg
  have hH := exists_filter_succ hG hβ
  have hF := isAssignments_dual hU hu.nonempty (fun D hD ↦ (hu.infinite D hD).1) hu.directed
  have h1 := aleph1_st hG (B.index_succ hb)
  rw [← h1] at hX hH hcp
  obtain ⟨_, hX', hH'⟩ := hX.laver_copy hH hF hcp hk
  intro a ha s hs hsO W hgen hW hloc _ hc
  have hab : a ⊆ b := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h)
    (B.subset_of_mem (B.index_lt hb) ·)
  have hsb := st_mono hG (B.index_lt hb) (B.index_of_mem (B.index_succ hb) ha) hab hs
  rw [← h1] at hgen
  exact hc.laver_of_positive hW hloc hF (hpos s hsb hsO W hW hc hgen) hX' hH'

/-- The Laver-Prikry forcing at a successor of a limit preserves the separation matrices. -/
theorem LimitPairs.preservesGenerated (hB : LimitPairs S B)
    (hG : IsGeneric (B.poset B.index_top) G) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hb : b ∈ aleph2In M.carrier) (hl : IsLim b) :
    PreservesGenerated S hG (succ_mem_aleph2In hb) := by
  obtain ⟨hg, U, hU, hu, k, hk, hcp⟩ := hB.exists_copy hG hCH hdia hb hl
  refine hu.ultra.preservesGenerated hG hb hg hU hk hcp fun s hsb hsO W hW hc hgen ↦ ?_
  exact hc.positive_dual hW hgen hu.ultra
    (hu.data_alternatives hG hb hl hsO (ZFSet.empty_subset _) hsb (empty_mem _))

end TopologyByExample.IndependentSplitting
