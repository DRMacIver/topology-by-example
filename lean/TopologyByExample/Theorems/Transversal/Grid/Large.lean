/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Realization
import TopologyByExample.Theorems.Transversal.Grid.Full
import TopologyByExample.Theorems.Transversal.Grid.Partial
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The sharp product bound for both transversal dichotomies

The obstructions live on countable grids. At 𝔟 non-indiscrete
coordinates there is enough room for all their tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

open TopologicalSpace

variable {K : Type} {Y : K → Type*} [∀ i, TopologicalSpace (Y i)]
  [Nonempty (∀ i, Y i)]

/-- Neither dichotomy can hold in a nonempty product with at least 𝔟
non-indiscrete factors. -/
theorem failure_pi (hc : boundingNumber ≤ #{i : K | NontrivialTopology (Y i)}) :
    ¬FullTransversalDichotomy (∀ i, Y i) ∧ ¬PartialTransversalDichotomy (∀ i, Y i) := by
  constructor
  · obtain ⟨I, E, hi, he, hw, hf⟩ := full_tests
    obtain ⟨x, p, hp⟩ := models_large_pi E hi hc
    exact fun h ↦ hp.not_full he (Equiv.refl ℕ) hw hf (h.out x)
  obtain ⟨I, E, hi, he, hw, hf⟩ := partial_tests
  obtain ⟨x, p, hp⟩ := models_large_pi E hi hc
  obtain ⟨r⟩ : Nonempty (ℕ ≃ ℕ × ℕ) := nonempty_equiv_of_countable
  exact fun h ↦ hp.not_partial he r hw hf (h.out x)

/-- In a nonempty product of α₁ spaces, either dichotomy is equivalent
to having fewer than 𝔟 non-indiscrete factors. -/
theorem pi_iff (h : ∀ i, Space .one (Y i)) :
    (FullTransversalDichotomy (∀ i, Y i) ↔
      #{i : K | NontrivialTopology (Y i)} < boundingNumber) ∧
    (PartialTransversalDichotomy (∀ i, Y i) ↔
      #{i : K | NontrivialTopology (Y i)} < boundingNumber) :=
  ⟨⟨fun h' ↦ lt_of_not_ge fun hn ↦ (failure_pi hn).1 h',
    fun hc ↦ full_of_half (one_half (one_pi_of_small hc h))⟩,
   ⟨fun h' ↦ lt_of_not_ge fun hn ↦ (failure_pi hn).2 h',
    fun hc ↦ partial_of_three (two_three (one_two (one_pi_of_small hc h)))⟩⟩

/-- The Cantor cube on any set of size at least 𝔟 contains the two
obstructions. -/
theorem failure_cube (hc : boundingNumber ≤ #K) :
    ¬FullTransversalDichotomy (K → Bool) ∧ ¬PartialTransversalDichotomy (K → Bool) := by
  apply failure_pi (Y := fun _ : K ↦ Bool)
  have h : {i : K | NontrivialTopology Bool} = univ :=
    eq_univ_of_forall fun _ ↦ inferInstance
  rwa [h, mk_univ]

end TopologyByExample.Alpha.Transversal.Grid
