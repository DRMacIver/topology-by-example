/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.LocalTests
import all TopologyByExample.Forcing.ProperPreservation.Tests

/-!
# A formula for global row tests

The tests for a table can be given by a sequence of subsets of the natural numbers.
Quantifying over codes of such sequences avoids countability predicates in the formula
for choosing an order with global tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset ProperPreservation

/-- Countably many tests for each table suffice for predensity throughout the poset. -/
@[expose] def GlobalTests (V : Set ZFSet.{u})
    (p l rows r : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ a ∈ p, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ rows ∧
    ∃ b ∈ p, ZFSet.pair b a ∈ l ∧ ZFSet.pair b i ∈ D) →
    ∃ B ∈ V, ∀ H ∈ V, Passes ZFSet.omega rows r B H → ∀ x ∈ p, Answer p l D H x

/-- The order and the two relations are the four parameters of the formula. -/
theorem uniform_globalTests : Uniform.{u} fun V _ ρ ↦ GlobalTests V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold GlobalTests Passes Answer
  uform_auto

/-- A countable family of tests can be indexed by the natural numbers. -/
theorem globalTests_iff {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (rows r : ZFSet.{u}) : GlobalTests V Q.P Q.le rows r ↔ HasTests V Q rows r := by
  constructor
  · intro h D hD ht
    obtain ⟨B, hB, htest⟩ := h D hD ht
    refine ⟨ZFSet.omega, omega_mem, isCountableIn_omega, B, hB, fun H hH hHc hit x hx ↦ ?_⟩
    have hp : Passes ZFSet.omega rows r B (H ∩ ZFSet.omega) := by
      refine ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun i hi j hj hij hiH ↦ ZFSet.mem_inter.mpr
        ⟨hHc i hi j hj hij (ZFSet.mem_inter.mp hiH).1, hj⟩, fun n hn hm ↦ ?_⟩
      obtain ⟨i, hi, hiH⟩ := hit n hn ⟨ZFSet.sep_subset, fun m hm' ↦ by
        obtain ⟨i, hi, hie, hni⟩ := hm m hm'
        exact ⟨i, mem_natSection.mpr ⟨hi, hni⟩, hie⟩⟩
      obtain ⟨hi, hni⟩ := mem_natSection.mp hi
      exact ⟨i, hi, hni, ZFSet.mem_inter.mpr ⟨hiH, hi⟩⟩
    obtain ⟨a, ha, i, hi, hai, hc⟩ := htest _ (inter_mem hH omega_mem) hp x hx
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, (ZFSet.mem_inter.mp hi).1, hai⟩, hc⟩
  · intro h D hD ht
    obtain ⟨B, hB, -, hb⟩ := IndexedRows.HasTests.exists_code (J := ZFSet.omega) h hD ht
    exact ⟨B, hB, fun H hH hp ↦ hb V (Set.Subset.refl V) H hH hp.1 hp.2.1 hp.2.2⟩

end TopologyByExample.Forcing.FreeBranches
