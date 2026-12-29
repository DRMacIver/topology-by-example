/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.ProperIteration.AddTop
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Countably many tests below a condition

A real codes a sequence of tests. A closed set passes if it meets each test meeting all
rows. Local tests for a table suffice to make the entries for each passing set predense
below a given condition. We use the order as a pair of sets so that this property can be
included in the formula choosing the orders of an iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset FarRelationRows FarRelationRows.Joint

/-- The set of numbers is closed under the relation and meets all the relevant tests. -/
def Passes (w e r B H : ZFSet.{u}) : Prop :=
  H ⊆ w ∧ (∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H) ∧
    ∀ n ∈ w, (∀ m ∈ w, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ZFSet.pair n i ∈ B) →
      ∃ i ∈ w, ZFSet.pair n i ∈ B ∧ i ∈ H

/-- The condition is compatible with an entry in a column in `H`. -/
def Answer (p l D H x : ZFSet.{u}) : Prop :=
  ∃ a ∈ p, ∃ i ∈ H, ZFSet.pair a i ∈ D ∧
    ∃ b ∈ p, ZFSet.pair b x ∈ l ∧ ZFSet.pair b a ∈ l

/-- A sequence of tests that works below `d` for all sets of numbers in `T`. -/
def TestsBelow (T : Set ZFSet.{u}) (w p l D e r d B : ZFSet.{u}) : Prop :=
  (∀ z ∈ B, ∃ n ∈ w, ∃ i ∈ w, z = ZFSet.pair n i) ∧
    ∀ x ∈ p, ZFSet.pair x d ∈ l → ∀ H ∈ T, Passes w e r B H → Answer p l D H x

/-- For each table naming a set which meets all rows, densely there are countably many
tests in the ground model which suffice below the condition. -/
def LocalTests (V : Set ZFSet.{u}) (p l e r : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ a ∈ p, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧
    ∃ b ∈ p, ZFSet.pair b a ∈ l ∧ ZFSet.pair b i ∈ D) →
    ∀ c ∈ p, ∃ d ∈ p, ZFSet.pair d c ∈ l ∧ ∃ B ∈ V, TestsBelow V ZFSet.omega p l D e r d B

/-- The property has a uniform formula with the order and the two relations as parameters. -/
theorem uniform_localTests : Uniform.{u} fun V _ ρ ↦ LocalTests V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold LocalTests TestsBelow Passes Answer
  uform_auto

/-- Adjoining a greatest condition does not affect the tests on the dense original order. -/
theorem LocalTests.addTop {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {e r : ZFSet.{u}} (h : LocalTests V Q.P Q.le e r) (h0 : ∅ ∉ Q.P) :
    LocalTests V (Joint.addTop Q h0).P (Joint.addTop Q h0).le e r := by
  intro D hD ht c hc
  obtain ⟨c', hc', hc'c⟩ : ∃ c' ∈ Q.P, (Joint.addTop Q h0).Le c' c := by
    rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    · exact ⟨_, Q.one_mem_P, (Joint.addTop Q h0).le_one _ (mem_addTop Q.one_mem_P)⟩
    exact ⟨c, hc, (addTop_le_iff hc).mpr (Q.le_refl _ hc)⟩
  have ht' : RowHitting.SetTable Q e D := by
    intro a ha m hm
    obtain ⟨i, hi, hmi, b, -, hba, hbi⟩ := ht a (mem_addTop ha) m hm
    have hba' := (addTop_le_iff (h0 := h0) ha).mp hba
    exact ⟨i, hi, hmi, b, hba'.mem_left, hba', hbi⟩
  obtain ⟨d, hd, hdc, B, hB, hseq, htest⟩ := h D hD ht' c' hc'
  have hdc' := (addTop_le_iff (h0 := h0) hc').mpr hdc
  refine ⟨d, mem_addTop hd, hdc'.trans hc'c, B, hB, hseq, fun x _ hxd H hH hp ↦ ?_⟩
  have hx := (addTop_le_iff (h0 := h0) hd).mp hxd
  obtain ⟨a, ha, i, hi, hai, b, hb, hbx, hba⟩ := htest x hx.mem_left hx H hH hp
  exact ⟨a, mem_addTop ha, i, hi, hai, b, mem_addTop hb, (addTop_le_iff hx.mem_left).mpr hbx,
    (addTop_le_iff ha).mpr hba⟩

end TopologyByExample.Forcing.FreeBranches
