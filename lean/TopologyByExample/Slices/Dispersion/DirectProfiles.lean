/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.FamilyRules
public import TopologyByExample.Slices.Dispersion.PriorDirect
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Catalogue profile families for direct examples

Each family consists of countable-dispersion spaces without cut points.
For open extensions the five choices are independent. Closed extensions
allow either strong paracompactness sign. The countably infinite examples
change three properties together. The circle and the two subsingletons
give three combinations of first homology and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

open PilotPriorDirect

namespace OpenRows

/-- The five varying coordinates of open extensions can be changed freely. -/
abbrev seed (_ : List ℕ) : Prop := True

/-- Realise all changes of α₁, Baire, dimension, π-weight and weight. -/
theorem realise : UnionProfileFamily 16 property seed [7, 14, 16]
    [5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16] := by
  apply certifyWith (accept := fun r ↦ ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X)
    (fun h ↦ h)
  intro ts _ hf r h
  exact open_rows ((h 4).mpr (hf 5 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 6).mp (hf 7 (by decide))))
    ((h 7).mpr (hf 8 (by decide))) ((h 8).mpr (hf 9 (by decide)))
    ((h 9).mpr (hf 10 (by decide))) ((h 10).mpr (hf 11 (by decide)))
    ((h 11).mpr (hf 12 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 13).mp (hf 14 (by decide))))
    ((h 14).mpr (hf 15 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 15).mp (hf 16 (by decide))))

/-- Change α₁. -/
theorem alpha : seed [1] := trivial
/-- Change Baireness. -/
theorem baire : seed [2] := trivial
/-- Change countable dimension. -/
theorem dimension : seed [3] := trivial
/-- Change countable π-weight. -/
theorem piWeight : seed [4] := trivial
/-- Change the weight bound. -/
theorem weight : seed [13] := trivial

assert_standard_axioms realise

end OpenRows

namespace ClosedRows

/-- Strong paracompactness may change. -/
abbrev seed (_ : List ℕ) : Prop := True

/-- Closed extensions of the interval and of the line realise both signs. -/
theorem realise : UnionProfileFamily 16 property seed [7, 10, 14, 16]
    [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16] := by
  apply certifyWith (accept := fun r ↦ ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X)
    (fun h ↦ h)
  intro ts _ hf r h
  exact closed_rows ((h 0).mpr (hf 1 (by decide))) ((h 1).mpr (hf 2 (by decide)))
    ((h 2).mpr (hf 3 (by decide))) ((h 3).mpr (hf 4 (by decide)))
    ((h 4).mpr (hf 5 (by decide))) ((h 5).mpr (hf 6 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 6).mp (hf 7 (by decide))))
    ((h 7).mpr (hf 8 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 9).mp (hf 10 (by decide))))
    ((h 10).mpr (hf 11 (by decide))) ((h 11).mpr (hf 12 (by decide)))
    ((h 12).mpr (hf 13 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 13).mp (hf 14 (by decide))))
    ((h 14).mpr (hf 15 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 15).mp (hf 16 (by decide))))

/-- Change strong paracompactness. -/
theorem strong : seed [9] := trivial

assert_standard_axioms realise

end ClosedRows

namespace CountableRows

/-- Change α₁, countable π-weight and strong paracompactness together. -/
abbrev seed (t : List ℕ) : Prop := (1 ∈ t ↔ 9 ∈ t) ∧ (4 ∈ t ↔ 9 ∈ t)

/-- The ultrafilter space and the square of the compactified rational line. -/
theorem realise : UnionProfileFamily 16 property seed [2, 4, 5, 7, 8, 9, 14, 16]
    [2, 3, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16] := by
  apply certifyWith (accept := fun r ↦ ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X)
    (fun h ↦ h)
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have ha : r.a = true ↔ ¬d 1 := h 0
  have hp : r.p = true ↔ d 4 := h 3
  have hk : r.s = true ↔ d 9 := h 8
  have ea : d 1 ↔ d 9 := exists_congr fun t ↦ and_congr_right fun ht ↦ (hs t ht).1
  have ep : d 4 ↔ d 9 := exists_congr fun t ↦ and_congr_right fun ht ↦ (hs t ht).2
  have he : r.a = !r.s := by
    rw [Bool.eq_iff_iff, Bool.not_eq_true', Bool.eq_false_iff, ne_eq, ha, hk, ea]
  exact countable_rows he (Bool.eq_false_iff.mpr (mt (h 1).mp (hf 2 (by decide))))
    ((h 2).mpr (hf 3 (by decide))) (Bool.eq_iff_iff.mpr (hp.trans (ep.trans hk.symm)))
    (Bool.eq_false_iff.mpr (mt (h 4).mp (hf 5 (by decide))))
    ((h 5).mpr (hf 6 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 6).mp (hf 7 (by decide))))
    (Bool.eq_false_iff.mpr (mt (h 7).mp (hf 8 (by decide))))
    ((h 9).mpr (hf 10 (by decide))) ((h 10).mpr (hf 11 (by decide)))
    ((h 11).mpr (hf 12 (by decide))) ((h 12).mpr (hf 13 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 13).mp (hf 14 (by decide))))
    ((h 14).mpr (hf 15 (by decide)))
    (Bool.eq_false_iff.mpr (mt (h 15).mp (hf 16 (by decide))))

/-- Replace the free ultrafilter space by the square. -/
theorem square : seed [1, 4, 9] := by simp [seed]

assert_standard_axioms realise

end CountableRows

namespace TinyRows

/-- Losing trivial first homology also loses the fixed-point property. -/
abbrev seed (t : List ℕ) : Prop := 12 ∈ t → 15 ∈ t

/-- Start at a singleton. The empty space and the circle give the other rows. -/
theorem realise : UnionProfileFamily 16 property seed [16]
    [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 16] := by
  apply certifyWith (accept := fun r ↦ ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X)
    (fun h ↦ h)
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hh : r.h = true ↔ ¬d 12 := h 11
  have hF : r.F = true ↔ ¬d 15 := h 14
  have ha : r.a = true := (h 0).mpr (hf 1 (by decide))
  have hb : r.b = true := (h 1).mpr (hf 2 (by decide))
  have hz : r.z = true := (h 2).mpr (hf 3 (by decide))
  have hp : r.p = true := (h 3).mpr (hf 4 (by decide))
  have hg : r.g = true := (h 4).mpr (hf 5 (by decide))
  have hD : r.D = true := (h 5).mpr (hf 6 (by decide))
  have hl : r.l = true := (h 6).mpr (hf 7 (by decide))
  have hm : r.m = true := (h 7).mpr (hf 8 (by decide))
  have hk : r.s = true := (h 8).mpr (hf 9 (by decide))
  have hc : r.c = true := (h 9).mpr (hf 10 (by decide))
  have ht : r.t = true := (h 10).mpr (hf 11 (by decide))
  have hw : r.w = true := (h 12).mpr (hf 13 (by decide))
  have hA : r.A = true := (h 13).mpr (hf 14 (by decide))
  have hC : r.C = false := Bool.eq_false_iff.mpr (mt (h 15).mp (hf 16 (by decide)))
  by_cases e : r.h = true
  · exact tiny_rows ha hb hz hp hg hD hl hm hk hc ht e hw hA hC
  obtain ⟨t, hu, v⟩ := not_not.mp (mt hh.mpr e)
  have hn : r.F = false := Bool.eq_false_iff.mpr fun u ↦ hF.mp u ⟨t, hu, hs t hu v⟩
  exact circle_row ha hb hz hp hg hD hl hm hk hc ht (Bool.eq_false_iff.mpr e) hw hA hn hC

/-- Pass to the empty space. -/
theorem empty : seed [15] := by simp [seed]
/-- Pass to the circle. -/
theorem circle : seed [12, 15] := by simp [seed]

assert_standard_axioms realise

end TinyRows

end TopologyByExample.Pilot
