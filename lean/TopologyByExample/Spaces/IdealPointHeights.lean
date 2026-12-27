/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Finite descents below countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

/-- Enumerate the ordinals below or equal to a given countable ordinal. -/
def entry (a : OmegaOne) : ℕ → Iic a :=
  have := (OmegaOne.countable_Iic a).to_subtype
  have : Nonempty (Iic a) := ⟨⟨a, mem_Iic.mpr le_rfl⟩⟩
  (exists_surjective_nat (Iic a)).choose

theorem onto (a : OmegaOne) : Surjective (entry a) := by
  have := (OmegaOne.countable_Iic a).to_subtype
  have : Nonempty (Iic a) := ⟨⟨a, mem_Iic.mpr le_rfl⟩⟩
  exact (exists_surjective_nat (Iic a)).choose_spec

/-- Height before reading the next digit of a sequence. -/
def height (a : OmegaOne) (f : ℕ → ℕ) : ℕ → OmegaOne
  | 0 => succ a
  | i + 1 => (entry a (f i)).val

/-- The first k digits encode a strictly decreasing sequence. -/
def Desc (a : OmegaOne) (f : ℕ → ℕ) (k : ℕ) : Prop :=
  ∀ i < k, height a f (i + 1) < height a f i

/-- A collection of prefixes with unbounded remaining heights. -/
structure Stage where
  /-- Indices still under consideration. -/
  indices : Set OmegaOne
  /-- Current heights. -/
  h : OmegaOne → OmegaOne
  /-- Every smaller height can be named. -/
  bound : ∀ a, h a ≤ succ a
  /-- The heights are unbounded among the current indices. -/
  high : ∀ b, ∃ a ∈ indices, b < h a

namespace Stage

variable (S : Stage)

/-- Some next digit leaves unbounded room for further descent. -/
theorem step : ∃ j : ℕ, ∀ b : OmegaOne, ∃ a ∈ S.indices,
    (entry a j).val < S.h a ∧ b < (entry a j).val := by
  by_contra! h
  choose u hu using h
  obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
  obtain ⟨a, ha, h⟩ := S.high (succ r)
  have hle : succ r ≤ a := lt_succ_iff.mp (h.trans_le (S.bound a))
  obtain ⟨j, hj⟩ := onto a ⟨succ r, hle⟩
  have he : (entry a j).val = succ r := congrArg Subtype.val hj
  exact (lt_succ r).not_ge (he.symm.trans_le
    ((hu j a ha (he.trans_lt h)).trans (hr (mem_range_self j))))

/-- The digit chosen for this stage. -/
def digit : ℕ := S.step.choose

/-- Restrict to ordinals at which the chosen digit decreases the height. -/
def next : Stage where
  indices := {a ∈ S.indices | (entry a S.digit).val < S.h a}
  h a := (entry a S.digit).val
  bound a := (entry a S.digit).property.trans (le_succ a)
  high b := by
    obtain ⟨a, ha, hl, hg⟩ := S.step.choose_spec b
    exact ⟨a, ⟨ha, hl⟩, hg⟩

end Stage

end Ranked.Tree

end TopologyByExample.IdealPoint
