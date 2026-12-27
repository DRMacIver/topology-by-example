/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsDensity
public import TopologyByExample.Theorems.DiamondLadders
import TopologyByExample.Theorems.SparseTwin007

/-!
# Countable dense families on the first uncountable ordinal

With a countable dense set of full rows, the initial segments form a
space of cardinality and density exactly the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

open Cardinals OrdinalCombinatorics

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

omit [LinearOrder L] in
theorem hereditary_of_countable (hc : D.Countable) : HereditarilyLindelofSpace D := by
  have := hc.to_subtype
  exact ⟨fun s _ ↦ (to_countable s).isLindelof⟩

theorem size_countable_rows [Infinite L] (hd : Dense D) (hc : D.Countable) :
    #(Point D) = #L :=
  le_antisymm (size_le.trans ((mul_le_mul' le_rfl
    (le_aleph0_iff_set_countable.mpr hc)).trans_eq (mul_aleph0_eq (aleph0_le_mk L))))
    (size_ge hd)

omit [LinearOrder L] in
theorem dense_family (hl : #L ≤ 𝔠) : ∃ D : Set (L → Bool), D.Countable ∧ Dense D := by
  have h : #L ≤ #(ℕ → Bool) := by
    rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]
    exact hl
  obtain ⟨e⟩ := (le_def _ _).mp h
  have : SeparableSpace (L → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  exact exists_countable_dense _

theorem short_size : #OmegaOne = ℵ₁ := by
  simpa only [OmegaOne, Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

theorem short_cof : Order.cof OmegaOne = ℵ₁ := by
  simpa only [OmegaOne, Nat.cast_zero, zero_add] using RudinDowker.cof_index 0

theorem short_below (a : OmegaOne) : (Iio a).Countable := to_countable _

/-- Countably many full rows dense in the binary cube on ω₁. -/
noncomputable def shortRows : Set (OmegaOne → Bool) :=
  (dense_family (short_size.le.trans aleph_one_le_continuum)).choose

theorem short_countable : shortRows.Countable :=
  (dense_family (short_size.le.trans aleph_one_le_continuum)).choose_spec.1

theorem short_dense : Dense shortRows :=
  (dense_family (short_size.le.trans aleph_one_le_continuum)).choose_spec.2

end TopologyByExample.InitialRows
