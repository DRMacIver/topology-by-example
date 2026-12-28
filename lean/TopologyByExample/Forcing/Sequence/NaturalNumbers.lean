/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Model.PairingNaturals
public import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# Pairs, sets and finite sequences of natural numbers

The set `natPairs` of the pairs of natural numbers, the set `natSeqs` of the finite sequences of
natural numbers, and the set `realsIn V` of the sets of natural numbers in a transitive model `V`
belong to the model. The first two are countable in it. The set `onesOf x` consists of the places
where the binary sequence `x` takes the value one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The pairs of natural numbers. -/
abbrev natPairs : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The finite sequences of natural numbers. -/
abbrev natSeqs : ZFSet.{u} := finSeqs ZFSet.omega

/-- The sets of natural numbers of the model. -/
abbrev realsIn (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := powersetIn V ZFSet.omega

/-- The set of the pairs of natural numbers belongs to the model. -/
theorem natPairs_mem : natPairs.{u} ∈ V := prod_mem omega_mem omega_mem

/-- The set of the finite sequences of natural numbers belongs to the model. -/
theorem natSeqs_mem : natSeqs.{u} ∈ V := finSeqs_mem_of_mem omega_mem

/-- The set of the reals of the model belongs to the model. -/
theorem realsIn_mem : realsIn V ∈ V := powersetIn_mem omega_mem

/-- A pair of numerals is a pair of natural numbers. -/
theorem pair_zfNat_mem_natPairs (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ natPairs :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩

/-- The set of the pairs of natural numbers is countable. -/
theorem isCountableIn_natPairs : IsCountableIn V natPairs :=
  isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega

/-- The set of the places where a binary sequence takes the value one. -/
def onesOf (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ZFSet.pair n (zfNat 1) ∈ x) ZFSet.omega

theorem mem_onesOf {x n : ZFSet.{u}} :
    n ∈ onesOf x ↔ n ∈ ZFSet.omega ∧ ZFSet.pair n (zfNat 1) ∈ x := ZFSet.mem_sep

theorem onesOf_mem {x : ZFSet.{u}} (hx : x ∈ V) : onesOf x ∈ V := by
  have hD := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := V) [zfNat.{u} 1, x]
    (by simp [hx, trans omega_mem (zfNat_mem_omega 1)])
  exact sep_mem_of_definable (hD.of_iff fun _ _ ↦ by simp) omega_mem

end TopologyByExample.Forcing
