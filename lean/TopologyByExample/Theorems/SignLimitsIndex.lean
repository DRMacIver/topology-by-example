/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignLimitsTerms
public import TopologyByExample.Theorems.SignLimitsInterval
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Order.Filter.AtTopBot.Prod

/-!
# Indices for the sign construction

The ultrafilter eventually sees each prescribed countable ordinal and
arbitrarily large natural numbers. A family of pairs that agrees up to
each ordinal in the current finite test therefore agrees eventually up
to each fixed tested stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology unitInterval

namespace TopologyByExample.SignLimits.Tower

/-- An index tests finitely many stages and a natural number. -/
abbrev Index := Finset OmegaOne × ℕ

/-- All labels at one step fit within this set. -/
abbrev Code := Set OmegaOne

/-- The root value and one label at each countable ordinal. -/
abbrev Points := I × (OmegaOne → Code)

/-- A fixed ultrafilter seeing all the finite tests. -/
def D : Ultrafilter Index := Ultrafilter.of atTop

theorem le_top : (D : Filter Index) ≤ atTop := Ultrafilter.of_le _

theorem free : (D : Filter Index) ≤ cofinite := le_top.trans atTop_le_cofinite

theorem tends_nat : Tendsto (Prod.snd : Index → ℕ) (D : Filter Index) atTop := by
  apply tendsto_atTop.2
  intro n
  exact ((eventually_ge_atTop ((∅, n) : Index)).filter_mono le_top).mono fun _ h ↦ h.2

theorem test (a : OmegaOne) : ∀ᶠ i in (D : Filter Index), a ∈ i.1 := by
  filter_upwards [(eventually_ge_atTop (({a}, 0) : Index)).filter_mono le_top] with i hi
  exact (show ({a} : Finset OmegaOne) ⊆ i.1 from hi.1) (Finset.mem_singleton_self a)

theorem ordinal_size : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

theorem index_size : #Index ≤ ℵ₁ := by
  rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite, ordinal_size, mk_nat]
  exact (mul_le_mul_right aleph0_lt_aleph_one.le _).trans_eq
    (Cardinal.mul_eq_self aleph0_lt_aleph_one.le)

theorem code_size : #Code = 2 ^ ℵ₁ := by rw [mk_set, ordinal_size]

theorem points_size : #Points ≤ 2 ^ ℵ₁ := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' interval_size (function_size ordinal_size.le code_size.le)).trans_eq
    (Cardinal.mul_eq_self (aleph0_lt_aleph_one.le.trans (cantor _).le))

/-- Each finite test on a nonempty subset of the stages has a largest
relevant stage, allowing an arbitrary stage of that subset if no test applies. -/
theorem test_bound {s : Set OmegaOne} (hs : s.Nonempty) (i : Index) :
    ∃ a ∈ s, ∀ b ∈ i.1, b ∈ s → b ≤ a := by
  classical
  obtain ⟨x, hx⟩ := hs
  let t := insert x (i.1.filter (· ∈ s))
  have ht : t.Nonempty := Finset.insert_nonempty _ _
  refine ⟨t.max' ht, ?_, fun b hb hbs ↦ Finset.le_max' _ _ (Finset.mem_insert_of_mem
    (Finset.mem_filter.mpr ⟨hb, hbs⟩))⟩
  rcases Finset.mem_insert.mp (t.max'_mem ht) with h | h
  · rwa [h]
  · exact (Finset.mem_filter.mp h).2

end TopologyByExample.SignLimits.Tower
