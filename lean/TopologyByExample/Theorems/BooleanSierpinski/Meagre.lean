/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Tuples
import TopologyByExample.Theorems.LuzinSets
import Mathlib.MeasureTheory.Group.Prod
import TopologyByExample.Axioms.CichonDiagram

/-!
# Differences of sets avoiding null tuples

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open scoped Pointwise

variable {S : Set ℝ}

/-- The Sierpiński intersection property holds for differences as well.
Only the tests on singletons and ordered pairs are needed. -/
theorem NullTuples.countable_difference (hs : NullTuples S) {N : Set ℝ} (hn : volume N = 0) :
    ((S - S) ∩ N).Countable := by
  have h2 : volume {p : Fin 2 → ℝ | p 0 - p 1 ∈ N} = 0 :=
    (volume_preserving_finTwoArrow ℝ).quasiMeasurePreserving.preimage_null
      ((quasiMeasurePreserving_sub volume volume).preimage_null hn)
  obtain ⟨C, hc, ht⟩ := hs 2 _ h2
  let A (x : ℝ) := (fun y ↦ x - y) '' (S ∩ ((fun y ↦ x - y) ⁻¹' N))
  let B (y : ℝ) := (fun x ↦ x - y) '' (S ∩ ((fun x ↦ x - y) ⁻¹' N))
  have ha (x) : (A x).Countable := (hs.countable_inter
    ((Measure.measurePreserving_sub_left volume x).quasiMeasurePreserving.preimage_null hn)).image _
  have hb (y) : (B y).Countable := (hs.countable_inter
    ((measurePreserving_sub_right volume y).quasiMeasurePreserving.preimage_null hn)).image _
  refine (((hc.biUnion fun x _ ↦ ha x).union (hc.biUnion fun y _ ↦ hb y)).insert 0).mono ?_
  rintro z ⟨hz, hn⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := Set.mem_sub.mp hz
  by_cases he : x = y
  · exact .inl (sub_eq_zero.mpr he)
  by_cases hC : x ∈ C
  · exact .inr (.inl (mem_iUnion₂.mpr ⟨x, hC, y, ⟨hy, hn⟩, rfl⟩))
  by_cases hD : y ∈ C
  · exact .inr (.inr (mem_iUnion₂.mpr ⟨y, hD, x, ⟨hx, hn⟩, rfl⟩))
  have hi : Injective ![x, y] := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · rfl
    · exact (he hij).elim
    · exact (he hij.symm).elim
    · rfl
  exact (ht _ hi (Fin.forall_fin_two.mpr ⟨⟨hx, hC⟩, ⟨hy, hD⟩⟩) hn).elim

/-- Any subset meeting null sets in countable sets is meagre. -/
theorem meagre_of_countable_inter (h : ∀ N : Set ℝ, volume N = 0 → (S ∩ N).Countable) :
    IsMeagre S := by
  obtain ⟨M, N, hm, hn, he⟩ := CardinalCharacteristics.exists_isMeagre_and_volume_zero_cover_real
  refine (hm.union (LuzinCH.isMeagre_of_countable (h N hn))).mono fun x hx ↦ ?_
  exact Or.imp_right (fun h ↦ ⟨hx, h⟩) (show x ∈ M ∪ N by rw [he]; exact trivial)

/-- The difference set is meagre in the ordinary line. -/
theorem NullTuples.meagre_difference (hs : NullTuples S) : IsMeagre (S - S) :=
  meagre_of_countable_inter fun _ h ↦ hs.countable_difference h

/-- The difference set meets null sets countably and is meagre. -/
theorem NullTuples.difference_set (hs : NullTuples S) :
    (∀ N : Set ℝ, volume N = 0 → ((S - S) ∩ N).Countable) ∧ IsMeagre (S - S) :=
  ⟨fun _ h ↦ hs.countable_difference h, hs.meagre_difference⟩

end TopologyByExample.BooleanSierpinski
