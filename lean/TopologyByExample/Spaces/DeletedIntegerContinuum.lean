/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.NestedIntervalContinuum

/-!
# The continuum-sized deleted integer topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Cardinal
namespace TopologyByExample.DeletedIntegerContinuum

/-- The deleted integer product model, with real-sized indiscrete blocks. -/
abbrev Space := ℕ × WithTopology ℝ ⊤

/-- A bijection between the discrete integers and the discrete naturals is a homeomorphism. -/
def integerNatHomeomorph : ℤ ≃ₜ ℕ where
  toEquiv := Equiv.intEquivNat
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

/-- The deleted integer presentation is homeomorphic to the real-block product model. -/
noncomputable def presentationHomeomorph :
    WithTopology DeletedInteger.Carrier deletedIntegerTopology ≃ₜ Space :=
  nonempty_homeomorph_deletedIntegerTopology.some.trans
    (integerNatHomeomorph.prodCongr NestedIntervalContinuum.indiscreteIntervalHomeomorph)

/-- The deleted integer topology has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum Space := by
  unfold CardinalityContinuum Space
  rw [mk_prod, mk_nat, mk_congr (WithTopology.equiv ℝ ⊤), mk_real,
    lift_aleph0, lift_continuum, aleph0_mul_continuum]

/-- The deleted integer topology is uncountable. -/
theorem not_countable : ¬ Countable Space := by
  intro h
  have hc := mk_le_aleph0 (α := Space)
  rw [show #Space = 𝔠 from cardinality_continuum] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

end TopologyByExample.DeletedIntegerContinuum
