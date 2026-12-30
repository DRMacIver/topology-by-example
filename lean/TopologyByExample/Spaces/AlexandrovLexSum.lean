/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.UpperTopologyLexDirectSum
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The Alexandrov topology on the lexicographic direct sum over ω₁

The ordered group of finitely supported integer functions has a lower bound
for every sequence. In the topology of all upper sets, each such bound is
a limit of the sequence and distinct points have distinct neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Topology.WithUpperSet

namespace TopologyByExample.AlexandrovLexSum

local notation "G" => SatW2UpperLexSum.Space

/-- All upward sets are open in this topology on the lexicographic sum. -/
abbrev Space := WithUpperSet G

instance : Nontrivial Space := inferInstanceAs (Nontrivial G)

instance : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  have hxy := Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes
  have hyx := Topology.IsUpperSet.specializes_iff_le.mp h.specializes
  exact ofUpperSet.injective (le_antisymm hxy hyx)

/-- The positive unit vector specializes to zero. -/
theorem not_t1 : ¬ T1Space Space := by
  intro ht
  have h := SatW2UpperLexSum.zero_lt_unitVec ⊥
  have hs : toUpperSet (SatW2UpperLexSum.unitVec ⊥) ⤳ toUpperSet (0 : G) :=
    Topology.IsUpperSet.specializes_iff_le.mpr h.le
  have he := specializes_iff_eq.mp hs
  exact h.ne' he

/-- Translation is an order automorphism and hence a homeomorphism. -/
def translate (c : G) : Space ≃ₜ Space where
  toEquiv := ofUpperSet.trans ((Equiv.addRight c).trans toUpperSet)
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦
    SatW2UpperLexSum.add_le_add_right h c
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦
    SatW2UpperLexSum.add_le_add_right h (-c)

instance : HomogeneousSpace Space where
  out x y := ⟨translate (ofUpperSet y - ofUpperSet x), by
    change ofUpperSet x + (ofUpperSet y - ofUpperSet x) = ofUpperSet y
    abel⟩

instance : SeqCompactSpace Space := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨m, hm⟩ := SatW2UpperLexSum.exists_lower_bound u
  refine ⟨toUpperSet m, trivial, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hU hmU
  exact Filter.Eventually.of_forall fun n ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU (hm n).le hmU

end TopologyByExample.AlexandrovLexSum
