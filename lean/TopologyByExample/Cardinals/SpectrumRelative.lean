/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.Cardinals.LargePowerSingularObstructions
public import TopologyByExample.Forcing.Examples.LargePowerSingularRelative
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The exact model input for the 32 countable power obstructions

A single initial model with CH and a sufficiently large countable power at
ℵ_ω suffices for all the positive hypotheses. GCH supplies the negative
hypothesis. Only the positive construction requires the initial model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

theorem continuum_interval_of_seven (h : (𝔠 : Cardinal.{0}) = aleph 7) :
    aleph.{0} 2 < 𝔠 ∧ (𝔠 : Cardinal.{0}) < aleph ω := by
  rw [h]
  exact ⟨aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (2 : ℕ) < 7)),
    aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 7)⟩

theorem excluded_by_gch {r : Rank8} (hr : r ∈ schObstructions) (h : GCH.{0}) : ¬Realised r := by
  rintro ⟨X, t, hi, ht, he⟩
  exact not_realised_of_sch (sch_of_gch h) hr X he

/-- A lower bound of ℵ_(ω+2) in the initial model suffices for the 28
orders with just one intermediate level. -/
def singleSuccSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 2)
    {r : Rank8} (hr : r ∈ singleSuccObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 1 h
  negConsistent := gchConsistentWithZFC
  of_pos hp :=
    singleSuccObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch (singleSuccObstructions_subset hr)

/-- A lower bound of ℵ_(ω+3) in the initial model suffices for all 32 orders. -/
def obstructionSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 3)
    {r : Rank8} (hr : r ∈ schObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (Order.succ (aleph.{0} ω)) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 2 h
  negConsistent := gchConsistentWithZFC
  of_pos hp := schObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch hr

assert_standard_axioms singleSuccSplit
assert_standard_axioms obstructionSplit

end TopologyByExample.Cardinals.Coverage
