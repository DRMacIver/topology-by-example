/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanShapes
public import TopologyByExample.Spaces.TransversalFanSmall
public import TopologyByExample.Spaces.TransversalFanMartin

/-!
# Examples of transversal fans

Two maximal constructions give examples in ZFC. The fan of all
countable partial transversals also tests trace codes. Under Martin's
axiom at ℵ₁ with continuum ℵ₂ we can combine finite intersections
and capture of uncountable partial transversals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Cardinal Thinning SetTheory

theorem boolean_short : #Bool ≤ 𝔠 ∧ (finiteFan Bool).ShortCodes :=
  ⟨mk_le_aleph0.trans aleph0_le_continuum, Or.inr (finiteFan_sharp _)⟩

theorem natural_short : #ℕ ≤ 𝔠 ∧ (finiteFan ℕ).ShortCodes :=
  ⟨mk_le_aleph0.trans aleph0_le_continuum, Or.inr (finiteFan_sharp _)⟩

theorem real_short : #ℝ ≤ 𝔠 ∧ (allCountable ℝ).ShortCodes :=
  ⟨mk_real.le, allCountable_short _⟩

variable (hma : MartinsAxiomKappa ℵ₁) (hc : continuum.{0} = aleph 2)

/-- A thinned fan on an alphabet of size ℵ₁ under Martin's axiom at ℵ₁
and a continuum of size ℵ₂. -/
def thinned : Data First := (martin_data first_size hma hc).choose

theorem thinned_full : Nontrivial First ∧ (thinned hma hc).Full := by
  have hu : Uncountable First := aleph0_lt_mk_iff.mp
    (aleph0_lt_aleph_one.trans_eq first_size.symm)
  exact ⟨inferInstance, (martin_data first_size hma hc).choose_spec.1⟩

theorem thinned_sharp : (thinned hma hc).Sharp :=
  (martin_data first_size hma hc).choose_spec.2.1

theorem thinned_captures : Uncountable First ∧ (thinned hma hc).CapturesUncountable :=
  ⟨aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq first_size.symm),
    (martin_data first_size hma hc).choose_spec.2.2⟩

theorem thinned_short : #First ≤ 𝔠 ∧ (thinned hma hc).ShortCodes :=
  ⟨first_size.trans_le (aleph_one_le_iff.mpr aleph0_lt_continuum),
    Or.inr (thinned_sharp hma hc)⟩

end TopologyByExample.TransversalFans.Data
