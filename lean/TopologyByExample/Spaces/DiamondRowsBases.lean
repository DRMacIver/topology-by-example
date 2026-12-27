/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPowers
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Bases and ω-covers of countable powers of row spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

open Cardinals CoverGames

/-- All finite powers of a countable power of a matched run are again
hereditarily Lindelöf. -/
theorem MatchedRun.omega (C : MatchedRun) (J : Type) [Countable J] :
    CountableSubcover .omega (J → C.Space) := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  have := C.power (Fin n × J)
  let d : (Fin n × J → C.Space) ≃ₜ (Fin n → J → C.Space) := Homeomorph.piCurry
  have : HereditarilyLindelofSpace (Fin n → J → C.Space) :=
    d.symm.isInducing.hereditarilyLindelofSpace
  infer_instance

/-- A countable power of any subspace of the binary cube on ω₁ has a
base of cardinality at most the continuum. -/
theorem weight_power (X : Set Cantor) (J : Type) [Countable J] :
    WeightAtMostContinuum (J → X) := by
  apply weight_le_continuum_iff.mp
  have hj : #J ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have hi : #Ω ≤ 𝔠 := card_Omega.trans_le aleph_one_le_continuum
  exact Standard.weight_power_le hj ((weight_subtype_le _).trans
    (Standard.weight_power_le hi
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)))

namespace Construction

variable (C : Construction)

/-- Every ω-cover of a countable power has a countable ω-subcover. -/
theorem omega (J : Type) [Countable J] : CountableSubcover .omega (J → C.Space) :=
  C.matched.omega J

/-- The weight of each countable power is at most the continuum. -/
theorem weight (J : Type) [Countable J] : WeightAtMostContinuum (J → C.Space) :=
  weight_power _ J

end Construction

end TopologyByExample.DiamondRows
