/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchBasic
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Choosing the ground-model alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open Ordinal

variable {I : Type}

/-- A countable subset can record an entire sequence. -/
theorem candidates_large [Infinite I] : #I ^ ℵ₀ ≤ #(candidates I) := by
  obtain ⟨e⟩ : Nonempty (ℕ × I ↪ I) := by
    change #(ℕ × I) ≤ #I
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat, aleph0_mul_eq (aleph0_le_mk I)]
  let f (x : ℕ → I) : candidates I := ⟨range fun n ↦ e (n, x n),
    countable_range _, ⟨_, mem_range_self 0⟩⟩
  have hi : Function.Injective f := by
    intro x y he
    funext n
    have hx : e (n, x n) ∈ (f x).val := mem_range_self n
    rw [he] at hx
    obtain ⟨m, hm⟩ := hx
    obtain ⟨rfl, h⟩ := Prod.mk.inj (e.injective hm)
    exact h.symm
  simpa only [mk_arrow, Cardinal.lift_id, mk_nat] using mk_le_of_injective hi

/-- At some infinite cardinal at least continuum, the set of
possible nonempty countable ranges has larger cardinality. -/
theorem alphabet :
    ∃ I : Type, Infinite I ∧ 𝔠 ≤ #I ∧ #I < #(candidates I) := by
  let κ : Cardinal.{0} := aleph ((𝔠).ord + ω)
  have hk : 𝔠 ≤ κ := (le_aleph_ord 𝔠).trans (aleph_le_aleph.mpr le_self_add)
  let I := κ.ord.ToType
  have hi : #I = κ := by rw [mk_toType, card_ord]
  have hi' := hk.trans_eq hi.symm
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans hi')
  have hc : κ.ord.cof = ℵ₀ := by
    rw [ord_aleph, cof_omega (isSuccLimit_add _ isSuccLimit_omega0),
      cof_add _ omega0_ne_zero, cof_omega0]
  refine ⟨I, this, hi', lt_of_lt_of_le ?_ candidates_large⟩
  rw [hi, ← hc]
  exact lt_power_cof_ord (aleph0_le_continuum.trans hk)

end TopologyByExample.ThinBranch
