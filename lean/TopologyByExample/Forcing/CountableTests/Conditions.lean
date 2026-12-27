/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Density
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Cardinals.CountableUnions

/-!
# Patterns on a countable set of Cohen coordinates

Finite restrictions to one row support form a set countable in the
ground model. Transport to a reference row always lands in this set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A n : ZFSet.{u}}

/-- Each integer is finite as an external set. -/
theorem finite_integer (hn : n ∈ ZFSet.omega) : Set.Finite {m | m ∈ n} := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  apply ((Set.finite_lt_nat k).image zfNat).subset
  intro m hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hm hn)
  exact ⟨l, zfNat_mem_iff.mp hm, rfl⟩

/-- A countable set C in the ground model containing exactly the
conditions supported in A. -/
theorem conditions (ha : A ∈ M) (hc : IsCountableIn M A) :
    ∃ C ∈ M, IsCountableIn M C ∧ ∀ p, p ∈ C ↔
      p ∈ (CohenSymmetry.Add M).P ∧ ∀ i m b, Bit p i m b → i ∈ A := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hk : aleph2In M ∈ M := aleph2In_mem
  have h2 := trans hw (zfNat_mem_omega 2)
  let D := ZFSet.prod (ZFSet.prod A ZFSet.omega) (zfNat 2)
  have hd : D ∈ M := prod_mem (prod_mem ha hw) h2
  have hdc : IsCountableIn M D :=
    isCountableIn_prod (prod_mem ha hw) h2 (isCountableIn_prod ha hw hc isCountableIn_omega)
      (isCountableIn_of_isFiniteIn h2 (isFiniteIn_of_finite h2
        (finite_integer (zfNat_mem_omega 2))))
  have hf := finSubsetsIn_mem hd
  have hfc : IsCountableIn M (finSubsetsIn M D) :=
    hasInjectionIn_finSubsetsIn hd hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hdc
  have hm := inter_mem (CohenSymmetry.Add M).P_mem hf
  refine ⟨_, hm, isCountableIn_of_subset hm hf (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hfc,
    fun p ↦ ?_⟩
  rw [ZFSet.mem_inter, mem_finSubsetsIn hd]
  constructor
  · rintro ⟨hp, _, hs, _⟩
    exact ⟨hp, fun i m b h ↦ (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs h)).1).1⟩
  rintro ⟨hp, hs⟩
  have hpm := trans (CohenSymmetry.Add M).P_mem hp
  refine ⟨hp, hpm, ?_, isFiniteIn_of_finite hpm (finite_bits hk hp)⟩
  intro x hx
  obtain ⟨i, m, b, rfl, h⟩ := exists_bit hk hp hx
  obtain ⟨⟨_, hw⟩, hb⟩ := bit_bounds hk hp h
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs _ _ _ h, hw⟩, hb⟩

end TopologyByExample.Forcing.PropertyDCohen
