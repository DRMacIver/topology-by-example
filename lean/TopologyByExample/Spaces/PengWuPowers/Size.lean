/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Group

/-!
# Cardinality of the groups and their finite powers

Code each word by a finite set of pairs consisting of a column index and its multiplier.
Countability of the multipliers supplies the upper bound. Nonseparability supplies the lower.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

open Cardinal

variable {n k : ℕ} (B : Blocks n)

theorem cardinality : #B.group = aleph 1 := by
  classical
  choose s f _ he using fun x : B.group ↦ x.property
  let code (x : B.group) := (s x).image (fun b ↦ (b, f x b))
  let read (t : Finset (Ω × coeff)) (a) := ∑ p ∈ t, column n p.1 a * p.2.val a
  have hr (x : B.group) : read (code x) = x.val := by
    funext a
    dsimp only [read, code]
    rw [he x _ le_rfl, Finset.sum_image]
    exact fun _ _ _ _ e ↦ congrArg Prod.fst e
  have hi : Function.Injective code := by
    intro x y e
    exact Subtype.ext ((hr x).symm.trans ((congrArg read e).trans (hr y)))
  apply le_antisymm
  · refine (mk_le_of_injective hi).trans ?_
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_omegaOne]
    exact mul_le_of_le (aleph0_le_aleph _) le_rfl (mk_le_aleph0.trans (aleph0_le_aleph _))
  · by_contra! h
    have : Countable B.group := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    exact B.not_separable inferInstance

theorem cardinality_power (hk : 0 < k) : #(Fin k → B.group) = aleph 1 := by
  rw [mk_arrow, lift_id, lift_id, B.cardinality, mk_fintype, Fintype.card_fin]
  exact power_nat_eq (aleph0_le_aleph _) hk

end Blocks

end TopologyByExample.PengWuPowers
