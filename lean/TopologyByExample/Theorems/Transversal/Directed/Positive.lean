/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Supports
public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.Transversal.Product.Unrestricted
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Both dichotomies in each coordinate

A recurring column suffices for α₃. With full transversals on every
thinning, one converging set meets every recurring column infinitely.
The set of these columns is therefore small and we can use cofinite
capture. This works even when the given rows overlap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Triple Third

namespace Bounds

variable {J : Set (Set ℕ)} (B : Bounds J) (P : Supply) (h : Good J)

include h

theorem unrestricted_at : UnrestrictedFullAt (B.apex P) := by
  intro s hs ht
  obtain ⟨A, ha, he⟩ := ht.meets_large hs row
  refine B.capture P h hs (h.lower (fun n hn ↦ mem_many.mpr (he n ?_)) (B.many_small P h ha))
  exact large_of_recurring hn

theorem three_at : Selects .three (B.apex P) := by
  apply selects_iff_disjoint.mpr
  intro s hs _
  by_cases hr : (recurring s).Nonempty
  · obtain ⟨n, hn⟩ := hr
    exact ⟨row n, (B.rows P n).2.2, large_of_recurring hn⟩
  obtain ⟨A, ha, hi⟩ := B.capture P h hs (h.finite (by
    rw [not_nonempty_iff_eq_empty.mp hr]
    exact finite_empty))
  refine ⟨A, ha, hi.mono fun i he ↦ ?_⟩
  let C : Set (B.X P) := A
  have hf : (s i \ C).Finite := he
  change (s i ∩ C).Infinite
  exact (hs i).2.1.inter_of_finite_sdiff hf

theorem positive :
    StronglyFrechetUrysohn (B.X P) ∧ Space .three (B.X P) ∧
      UnrestrictedFullTransversalDichotomy (B.X P) := by
  have hg := B.ground P
  have h₃ := (space_iff_at hg.isolated .three).mpr (B.three_at P h)
  have := hg.frechet
  have := three_four h₃
  refine ⟨StronglyFrechetUrysohn.of_alphaFour, h₃, ⟨?_⟩⟩
  intro y
  by_cases hy : y = B.apex P
  · exact hy.symm ▸ B.unrestricted_at P h
  intro r hr
  exact ((hr 0).2.1 (((hr 0).2.2 _ ((hg.isolated y hy).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

/-- The cofinite and infinite capture ideals coincide with the given
ideal on the standard array. -/
theorem capture_ideals :
    rowIdeal .cofinite (B.apex P) row = J ∧ rowIdeal .infinite (B.apex P) row = J := by
  have hl : J ⊆ rowIdeal .cofinite (B.apex P) row := by
    intro E he
    let s (n) := row n ∩ (Prod.fst ⁻¹' E)
    have hu : many (⋃ n, s n) ⊆ E := by
      intro n hn
      obtain ⟨d, hd : d.1 = n, hm⟩ := (mem_many.mp hn).nonempty
      obtain ⟨k, hk⟩ := mem_iUnion.mp hm
      exact hd ▸ (show d.1 ∈ E from hk.2)
    obtain ⟨A, ha, hm⟩ := B.merge P s (fun n ↦ (B.rows P n).2.2.subset inter_subset_left)
      (h.lower hu he)
    refine ⟨A, ha, fun n hn ↦ (hm n).subset (sdiff_subset_sdiff ?_ Subset.rfl)⟩
    exact fun d hd ↦ ⟨hd, show d.1 ∈ E from (show d.1 = n from hd).symm ▸ hn⟩
  have hr : rowIdeal .infinite (B.apex P) row ⊆ J := by
    rintro E ⟨A, ha, hm⟩
    exact h.lower (fun n hn ↦ mem_many.mpr (hm n hn)) (B.many_small P h ha)
  have hh := rowIdeal.cofinite_subset (B.rows P)
  exact ⟨Subset.antisymm (hh.trans hr) hl, Subset.antisymm hr (hl.trans hh)⟩

end Bounds

end TopologyByExample.Alpha.Transversal.DirectedIdeals
