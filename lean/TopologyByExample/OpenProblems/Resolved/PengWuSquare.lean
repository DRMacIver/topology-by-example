/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Spaces.PengWuPowers.Threshold

/-!
# A group whose square is not a continuous image of a subspace

Peng and Wu constructed a hereditarily Lindelöf topological group whose square is not Lindelöf. A
continuous image of a subspace of a hereditarily Lindelöf space is Lindelöf, so the square of their
group is not a continuous image of any subspace of the group. This answers in the negative Open
Problem 5.4.1 of Arhangel'skii and Tkachenko.

## References

* Y. Peng, L. Wu, *A Lindelöf group with non-Lindelöf square*, Adv. Math. 325 (2018), 215–242.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PengWuSquare

/-- A continuous image of a subspace of a hereditarily Lindelöf space is Lindelöf. -/
private theorem lindelof_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilyLindelofSpace X] {S : Set X} {f : S → Y} (hf : Continuous f)
    (hs : Surjective f) : LindelofSpace Y := by
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof S)
  exact .of_continuous_surjective hf hs

/-- The hereditarily Lindelöf group of Peng and Wu with a non-Lindelöf square has no subspace
that maps continuously onto the square. -/
public theorem op2788 :
    ¬ ArhangelskiiTkachenkoGroups1.At541InfiniteGroupSquareContinuousImageOfSubspace := by
  intro h
  have hl : HereditarilyLindelofSpace (PengWuPowers.Space 1) := PengWuPowers.hereditary one_pos
  have hi : Infinite (PengWuPowers.Space 1) := by
    rw [Cardinal.infinite_iff, PengWuPowers.cardinality]
    exact Cardinal.aleph0_le_aleph 1
  have : HereditarilyLindelofSpace (Multiplicative (PengWuPowers.Space 1)) := hl
  have : Infinite (Multiplicative (PengWuPowers.Space 1)) := hi
  have : T2Space (Multiplicative (PengWuPowers.Space 1)) :=
    inferInstanceAs (T2Space (PengWuPowers.subgroup 1))
  obtain ⟨S, f, hf, hs⟩ := h (Multiplicative (PengWuPowers.Space 1)) inferInstance inferInstance
    inferInstance
  have hL := lindelof_image hf hs
  refine PengWuPowers.not_lindelof_power (n := 1) (k := 2) one_lt_two ?_
  let g : Multiplicative (PengWuPowers.Space 1) × Multiplicative (PengWuPowers.Space 1) →
      Fin 2 → PengWuPowers.Space 1 := fun p ↦ ![p.1.toAdd, p.2.toAdd]
  have hg : Continuous g := by
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact continuous_toAdd.comp continuous_fst
    · exact continuous_toAdd.comp continuous_snd
  refine .of_continuous_surjective hg fun y ↦ ⟨(.ofAdd (y 0), .ofAdd (y 1)), ?_⟩
  funext i
  fin_cases i <;> rfl

end TopologyByExample.OpenProblems.Resolved.PengWuSquare
