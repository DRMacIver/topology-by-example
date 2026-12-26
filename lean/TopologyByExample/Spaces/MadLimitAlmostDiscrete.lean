/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MadLimit

/-!
# The nonisolated point of an almost disjoint family

A finite subfamily omits almost every element of each remaining member.
Hence the one-point topology of an infinite almost disjoint family has
exactly one nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ADFan

/-- An infinite almost disjoint family makes zero the sole nonisolated point. -/
theorem almostDiscrete_of_infinite {A : Set (Set ℕ)} (hi : A.Infinite)
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    @AlmostDiscreteSpace ℕ (topology A) := by
  let := topology A
  refine ⟨0, ?_, fun x hx h ↦ (hx (mem_singleton_iff.mp h).symm).elim⟩
  intro ho
  obtain ⟨F, hf, hF, he⟩ := ho (mem_singleton 0)
  obtain ⟨a, h, hn⟩ := hi.exists_notMem_finite hF
  have hfin := hF.biUnion (t := fun b ↦ a ∩ b) fun b hb ↦
    ha.2 _ h _ (hf hb) (fun e ↦ hn (e.symm ▸ hb))
  apply ha.1 a h
  apply ((hfin.union he).union (finite_singleton 0)).subset
  intro n hna
  by_cases hz : n ∈ ({0} : Set ℕ)
  · exact .inr hz
  by_cases hm : n ∈ ⋃₀ F
  · obtain ⟨b, hb, hnb⟩ := hm
    exact .inl (.inl (mem_iUnion₂.mpr ⟨b, hb, hna, hnb⟩))
  exact .inl (.inr ⟨hm, hz⟩)

/-- The one-point space of the chosen maximal family is almost discrete. -/
theorem almostDiscrete : AlmostDiscreteSpace Space :=
  almostDiscrete_of_infinite maximal.1 maximal.2.1

end TopologyByExample.ADFan
