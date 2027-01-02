/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.BinaryAll
public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Binary reals in a model of ZF

A binary real is a subset of ω × 2. The induced injection of power sets
codes it by a subset of ω. This uses no choice of representatives.

The definitions were extracted from `CantorSpace.Basic`.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Cantor space `2^ω` inside `M` consists of functions from `ω` to `2 = {0, 1}`. -/
def cantorRealsIn (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u} :=
  TransitiveModel.funsIn M ZFSet.omega.{u} (zfNat.{u} 2)

theorem cantorRealsIn_mem {M : Set ZFSet.{u}} [TransitiveZF M] : cantorRealsIn M ∈ M :=
  TransitiveModel.funsIn_mem TransitiveModel.omega_mem
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem mem_cantorRealsIn {M : Set ZFSet.{u}} [TransitiveZF M] {x : ZFSet.{u}} :
    x ∈ cantorRealsIn M ↔ x ∈ M ∧ ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x :=
  TransitiveModel.mem_funsIn TransitiveModel.omega_mem
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- Cantor space injects into the power set of ω. -/
theorem hasInjectionIn_cantorRealsIn_powerset_omega {M : Set ZFSet.{u}} [TransitiveZF M] :
    HasInjectionIn M (cantorRealsIn M) (powersetIn M ZFSet.omega) := by
  have hw := omega_mem (M := M)
  have h2 := zfNat_mem (M := M) 2
  exact hasInjectionIn_trans cantorRealsIn_mem (powersetIn_mem (prod_mem hw h2))
    (powersetIn_mem hw) (hasInjectionIn_funsIn_powersetIn_prod hw h2)
    (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hw h2) hw
      (isCountableIn_prod hw h2 isCountableIn_omega (isCountableIn_zfNat 2)))

end TopologyByExample.Forcing
