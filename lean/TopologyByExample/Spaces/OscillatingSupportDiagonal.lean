/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiagonalCoordinates
public import TopologyByExample.Spaces.OscillatingSupportOpens
import all TopologyByExample.Spaces.OscillatingSupports

/-!
# The diagonal of the space of oscillating supports

Truncating a row beyond the ranks of any countable test set leaves
all those coordinates unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

/-- A row need not be determined by countably many columns, even if those
columns include every label up to a fixed countable rank. -/
theorem not_gdeltaDiagonal : ¬IsGδ (diagonal Space) := by
  intro h
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  obtain ⟨M, hc, hs⟩ := separating_coordinates Topology.IsInducing.subtypeVal h
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hc.image Prod.fst)
  obtain ⟨δ, hδ⟩ := exists_gt β
  obtain ⟨d, hd, hv⟩ := exists_rank δ
  obtain ⟨x, hx⟩ := finite_pattern (finite_singleton d) (by simpa) (fun _ ↦ true)
  have hr : row (rep x) = x.val := congrArg Subtype.val (rep_eq x)
  have he : raw (rep x) d = true := by
    simpa only [row, hv, ↓reduceIte] using (congrFun hr d).trans (hx (mem_singleton d))
  have hlt : δ < (rep x).1 := by
    by_contra hn
    rw [above (show (rep x).1 ≤ d.1 by rw [hd]; exact not_lt.mp hn)] at he
    contradiction
  obtain ⟨b, hb, hvb, heq⟩ := truncate (rep_valid x) δ hlt.le
  have he' : pt b hvb = x := by
    apply hs
    intro i hi
    change row b i = x.val i
    rw [← hr]
    by_cases vi : Valid i
    · have hi' : i ∈ earlier δ := ⟨(hβ (mem_image_of_mem Prod.fst hi)).trans_lt hδ, vi⟩
      simp only [row, vi, ↓reduceIte, heq hi']
    · simp [row, vi]
  have hx' : x.val d = true := hx (mem_singleton d)
  rw [← he'] at hx'
  change row b d = true at hx'
  simp only [row, hv, ↓reduceIte, above (show b.1 ≤ d.1 by rw [hb, hd]),
    Bool.false_eq_true] at hx'

end TopologyByExample.OscillatingSupports
