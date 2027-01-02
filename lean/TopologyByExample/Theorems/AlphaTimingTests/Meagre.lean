/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Threshold
import all TopologyByExample.Theorems.AlphaBlocks

/-!
# An optimal family consisting of meagre ideals

Appending a finite-set factor makes any ideal meagre. Doing this
to every maximal ideal produces a detecting family for α₂. Each
of its ideals lies outside both the analytic and coanalytic classes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal MeasureTheory
open scoped Cardinal

namespace TopologyByExample.Alpha.Timing.Ultra

open CardinalCharacteristics

/-- The sets containing infinitely many whole triangular blocks have
infinite sections everywhere and so lie outside the Fubini ideal. -/
theorem fubini_meagre {J : Set (Set ℕ)} (hj : Law J) :
    IsMeagre (codes (fubini J)) := by
  by_contra hn
  let F (n : ℕ) := (fun i ↦ Nat.pair i n) '' Iic n
  have hf (n) : (F n).Finite ∧ (F n).Nonempty :=
    ⟨(finite_Iic n).image _, ⟨_, n, mem_Iic.mpr le_rfl, rfl⟩⟩
  have hd : Pairwise (Disjoint on F) := by
    intro n m h
    apply disjoint_left.mpr
    rintro _ ⟨i, -, rfl⟩ ⟨j, -, e⟩
    exact h (Nat.pair_eq_pair.mp e).2.symm
  obtain ⟨A, ha, he⟩ := coversBlocks_of_not_isMeagre hn F hf hd
  apply hj.proper
  refine hj.lower ?_ (mem_fubini.mp ha)
  intro i _
  apply (he.sdiff (finite_Iio i)).mono
  exact fun n hn ↦ hn.1 ⟨i, mem_Iic.mpr (le_of_not_gt hn.2), rfl⟩

/-- One extra coordinate on every maximal ideal gives a family of
meagre timing ideals, none analytic or coanalytic, detecting α₂
both by points and by infinite intersections. -/
theorem meagre_tests :
    (∀ J ∈ fubini '' maxima, Law J ∧ IsMeagre (codes J) ∧
      ¬ AnalyticSet (codes J) ∧ ¬ AnalyticSet (codes J)ᶜ) ∧
      PointTests (fubini '' maxima) ∧ InfiniteTests (fubini '' maxima) := by
  have hc : Covers (fubini '' maxima) := fun q hq ↦
    ⟨_, mem_image_of_mem fubini (show dual q ∈ maxima from ⟨q, hq, rfl⟩), below_fubini (law hq)⟩
  have hl : ∀ J ∈ fubini '' maxima, Law J := by
    rintro _ ⟨I, hi, rfl⟩
    exact law_fubini (maxima_law I hi)
  refine ⟨?_, fun _ _ _ ↦ hc.two hl, fun _ _ _ ↦ hc.two_of_infinite hl⟩
  rintro _ ⟨_, ⟨q, hq, rfl⟩, rfl⟩
  have hj := law_fubini (law hq)
  exact ⟨hj, fubini_meagre (law hq),
    fun h ↦ not_below_analytic hq hj (.inl h) (below_fubini (law hq)),
    fun h ↦ not_below_analytic hq hj (.inr h) (below_fubini (law hq))⟩

/-- Under maximal pseudointersection number this meagre family has
the least possible cardinality. -/
theorem meagre_size (h : pseudoIntersectionNumber = 𝔠) : #(fubini '' maxima) = 2 ^ 𝔠 :=
  tests_card h (fun J hj ↦ (meagre_tests.1 J hj).1) (.inr (.inl meagre_tests.2.1))

end TopologyByExample.Alpha.Timing.Ultra
