/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPCoding
public import TopologyByExample.Spaces.RankedPFamily

/-!
# The upper bound on the number of possible labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

/-- Cardinality of the full set of labels and of each of the three spaces. -/
def size (A : Type) : Cardinal := (max 2 #A) ^ 𝔠

variable (A : Type)

theorem two_power_le : 2 ^ 𝔠 ≤ size A := power_le_power_right (le_max_left _ _)

theorem continuum_lt : 𝔠 < size A := (Cardinal.cantor _).trans_le (two_power_le A)

theorem aleph0_le_size : ℵ₀ ≤ size A := aleph0_le_continuum.trans (continuum_lt A).le

theorem tag_le : #A ≤ size A :=
  (le_max_right _ _).trans (self_le_power _ (one_le_aleph0.trans aleph0_le_continuum))

theorem size_power : size A ^ 𝔠 = size A := by
  rw [size, ← power_mul, mul_eq_self aleph0_le_continuum]

theorem size_countable_power : size A ^ ℵ₀ = size A := by
  rw [size, ← power_mul, continuum_mul_aleph0]

theorem label_le : #(Label A) ≤ size A := by
  apply (mk_le_of_injective (entry_injective (A := A))).trans
  simp only [mk_arrow, mk_list_eq_mk, mk_real, mk_option, mk_prod, lift_id, height_card]
  have hl : Order.succ 𝔠 ≤ size A := Order.succ_le_iff.mpr (continuum_lt A)
  have hs := aleph0_le_size A
  have ht := (mul_le_mul' hl (tag_le A)).trans_eq (mul_eq_self hs)
  exact (power_le_power_right
    ((add_le_add ht (one_le_aleph0.trans hs)).trans_eq (add_eq_self hs))).trans_eq (size_power A)

theorem space_le [Nonempty A] (q : Mode) : #(Space A q) ≤ size A := by
  obtain ⟨r, _⟩ := bound_height (countable_le (countable_empty (α := Height)))
    (fun i ↦ i.val)
  choose f hf using fun x : Space A q ↦
    realize x.val (subset_full q x.mem).1 r (Classical.arbitrary A)
  have hinj : Function.Injective f := by
    intro x y h
    exact Row.ext ((hf x).2.2.symm.trans ((congrArg supp h).trans (hf y).2.2))
  exact (mk_le_of_injective hinj).trans (label_le A)

end TopologyByExample.RankedP
