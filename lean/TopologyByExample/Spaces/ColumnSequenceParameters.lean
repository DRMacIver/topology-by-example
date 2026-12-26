/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceLocalCount
public import TopologyByExample.Spaces.ColumnSequenceSize
public import TopologyByExample.Spaces.ColumnSequenceMetric

/-!
# Parameters controlling column sequence spaces

Small label sets or countable neighbourhoods imply boundedness. At zero
positions boundedness is already tested by a single point per column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space Cardinal CardinalCharacteristics

variable {I : Type} {A : Data I}

/-- Every finite test passes when the heights are bounded. -/
theorem Bounded.finiteTest (h : A.Bounded) : A.FiniteTest := by
  obtain ⟨g, hg⟩ := h
  intro D _
  exact ⟨fun _ ↦ univ, g, fun _ ↦ ⟨isClopen_univ, subset_univ _⟩,
    fun i ↦ (hg i).mono fun _ hn _ ↦ hn⟩

/-- Fewer than 𝔟 labels always suffice for metrizability. -/
theorem bounded_of_small (A : Data I) (h : #I < boundingNumber) : A.Bounded := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt ((mk_range_le (f := A.height)).trans_lt h)
  exact ⟨g, fun i ↦ hg _ (mem_range_self i)⟩

theorem bounded_of_countable (A : Data I) (h : Countable I) : A.Bounded :=
  A.bounded_of_small (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber)

/-- With all positions zero the singleton portions already test boundedness. -/
theorem finiteTest_zero_iff (hz : ∀ i n, A.pos i n = 0) : A.FiniteTest ↔ A.Bounded := by
  refine ⟨fun h ↦ ?_, Bounded.finiteTest⟩
  obtain ⟨U, g, hu, ha⟩ := h (fun _ ↦ {0}) (fun _ ↦ finite_singleton _)
  exact ⟨g, fun i ↦ (ha i).mono fun n hn ↦ hn ((hu n).2 (hz i n))⟩

/-- The countable example, one copy of each constant height for each natural number. -/
def repeated : Data (ℕ × ℕ) where
  pos _ _ := 0
  height i _ := i.1

theorem repeated_not_finiteLevels : ¬repeated.FiniteLevels := by
  intro h
  obtain ⟨k, hk⟩ := h 0
  let f (n : ℕ) := (term (k + 1, n) 0 : repeated.Space)
  have hi : Function.Injective f := fun _ _ he ↦ congrArg Prod.snd (Space.term.inj he).1
  apply infinite_range_of_injective hi
  exact (hk _ (Nat.lt_succ_self k)).subset
    (range_subset_iff.mpr fun n ↦ ⟨(k + 1, n), rfl, rfl⟩)

/-- Zero heights with one label per binary sequence. -/
def flat : Data (ℕ → Bool) where
  pos _ _ := 0
  height _ _ := 0

theorem flat_finiteLevels : flat.FiniteLevels := by
  intro n
  refine ⟨0, fun m hm ↦ finite_empty.subset ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact (hm.ne hi).elim

theorem mk_binary : #(ℕ → Bool) = 𝔠 := by
  rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]

/-- Realize every possible height function with zero positions. -/
def universal : Data (ℕ → ℕ) where
  pos _ _ := 0
  height := id

theorem universal_not_finiteTest : ¬universal.FiniteTest := by
  intro h
  obtain ⟨g, hg⟩ := (finiteTest_zero_iff (A := universal) (fun _ _ ↦ rfl)).mp h
  obtain ⟨n, hn⟩ := (hg (fun n ↦ g n + 1)).exists
  exact Nat.not_succ_le_self _ hn

theorem mk_functions : #(ℕ → ℕ) = 𝔠 := by
  rw [mk_arrow, mk_nat, lift_id, aleph0_power_aleph0]

theorem uncountable_of_continuum (h : #I = 𝔠) : ¬Countable I :=
  fun hc ↦ aleph0_lt_continuum.not_ge (h ▸ mk_le_aleph0_iff.mpr hc)

theorem uncountable_of_aleph_one (h : #I = ℵ₁) : ¬Countable I :=
  fun hc ↦ aleph0_lt_aleph_one.not_ge (h ▸ mk_le_aleph0_iff.mpr hc)

/-- Infinite label sets of uncountable size have the same size as the whole space. -/
theorem cardinality_of_uncountable (A : Data I) (h : ¬Countable I) : #A.Space = #I :=
  A.cardinality.trans (max_eq_right (le_of_not_ge (mt mk_le_aleph0_iff.mp h)))

end TopologyByExample.ColumnSequences.Data
