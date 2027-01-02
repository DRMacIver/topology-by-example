/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic
public import TopologyByExample.Theorems.Transversal.Grid.Partial
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The two component tests on the grid

Domination replaces a condition on finite intersections with a
condition on how many coordinate values can occur.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

open Grid

variable {f : BoundingIndex → ℕ → ℕ} {A : Set D}

private theorem finite_columns (hf : Fast f) (ha : Passes (bands f) A) (n : ℕ) :
    {k | ∃ m, ((n, k), m) ∈ A}.Finite := by
  let S := {k | ∃ m, ((n, k), m) ∈ A}
  choose! m hm using show ∀ k ∈ S, ∃ m, ((n, k), m) ∈ A from fun _ h ↦ h
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.dominating m
  obtain ⟨N, hN⟩ := eventually_atTop.mp hi
  refine ((finite_Iio N).union ((ha (.inl (n, i))).image fun p ↦ p.1.2)).subset ?_
  intro k hk
  exact or_iff_not_imp_left.mpr fun he ↦
    ⟨((n, k), m k), ⟨hm k hk, rfl, hN k (le_of_not_gt he)⟩, rfl⟩

private theorem good_of_passes (hf : Fast f) (ha : Passes (bands f) A) : Good f A := by
  intro i
  choose! k m h using fun n
    (hn : ∃ k m, ((n, k), m) ∈ A ∧ k ≤ f i n ∧ f i (n + 1) < m) ↦ hn
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hf.dominating m
  obtain ⟨N, hN⟩ := eventually_atTop.mp hj
  refine ((finite_Iio N).union ((ha (.inr (i, j))).image fun p ↦ p.1.1)).subset ?_
  intro n hn
  exact or_iff_not_imp_left.mpr fun he ↦
    ⟨((n, k n), m n), ⟨(h n hn).1, (h n hn).2.1, (h n hn).2.2, hN n (le_of_not_gt he)⟩, rfl⟩

/-- Passing the original tests on the grid is exactly the conjunction
of the two independent requirements imposed by the factors. -/
theorem passes_iff (hf : Fast f) :
    Passes (bands f) A ↔ (∀ n, {k | ∃ m, ((n, k), m) ∈ A}.Finite) ∧ Good f A := by
  refine ⟨fun h ↦ ⟨finite_columns hf h, good_of_passes hf h⟩, ?_⟩
  rintro ⟨hc, hg⟩ (⟨n, i⟩ | ⟨i, j⟩)
  · have he := (hc n).biUnion (t := fun k ↦ Prod.mk (n, k) '' Iic (f i k))
      fun k _ ↦ (finite_Iic _).image _
    refine he.subset ?_
    rintro ⟨⟨l, k⟩, m⟩ ⟨ha, hb⟩
    change l = n ∧ m ≤ f i k at hb
    obtain ⟨rfl, hle⟩ := hb
    exact mem_iUnion₂.mpr ⟨k, ⟨m, ha⟩, m, hle, rfl⟩
  have he := (hg i).biUnion (t := fun n ↦
    (fun p : ℕ × ℕ ↦ ((n, p.1), p.2)) '' (Iic (f i n) ×ˢ Iic (f j n)))
    fun n _ ↦ ((finite_Iic _).prod (finite_Iic _)).image _
  refine he.subset ?_
  rintro ⟨⟨n, k⟩, m⟩ ⟨ha, hb⟩
  exact mem_iUnion₂.mpr ⟨n, ⟨k, m, ha, hb.1, hb.2.1⟩, (k, m), ⟨hb.1, hb.2.2⟩, rfl⟩

end TopologyByExample.Alpha.Transversal.Band
