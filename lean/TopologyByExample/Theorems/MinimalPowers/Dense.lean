/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Separate
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012

/-!
# Density of the primary roots of the circle

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}

open OpenProblems.Solutions.TbeOp0898 OpenProblems.Solutions.CompactAbelian

theorem dense_roots (hp : p.Prime) : Dense (roots p : Set Angles) := by
  let P : Subgroup Circle :=
    { carrier := {w | Additive.ofMul w ∈ roots p}
      one_mem' := (roots p).zero_mem
      mul_mem' := fun h k ↦ (roots p).add_mem h k
      inv_mem' := fun h ↦ (roots p).neg_mem h }
  intro x
  change x.toMul ∈ P.topologicalClosure
  by_contra hx
  obtain ⟨ψ, hψ, hh⟩ := exists_char_of_notMem _ P.isClosed_topologicalClosure hx
  obtain ⟨n, hn⟩ := exists_zpow_of_circle_char ψ
  have hm : n ≠ 0 := by
    rintro rfl
    exact hh ((hn _).trans (zpow_zero _))
  let _ := divisibleRoots hp
  obtain ⟨z, _, hz⟩ := nonzero_root hp
  let w := DivisibleBy.div z n
  have h : n • w = z := DivisibleBy.div_cancel z hm
  apply hz
  rw [← h]
  apply Subtype.ext
  change w.val.toMul ^ n = 1
  exact (hn _).symm.trans (hψ _ (P.le_topologicalClosure w.property))

end TopologyByExample.MinimalPowers
