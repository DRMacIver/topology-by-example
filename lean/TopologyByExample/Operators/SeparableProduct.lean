/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Products with a separable factor preserve the countable chain condition

A countable dense set in the separable factor supplies countably many copies of the
other factor whose union meets every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of a space satisfying the countable chain condition with a separable space
satisfies the countable chain condition. -/
theorem ccc_prod_of_separable_right [SeparableSpace Y]
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S ho hd
  obtain ⟨D, hc, hD⟩ := exists_countable_dense Y
  have hs (d : Y) : {s ∈ S | ((fun x : X ↦ (x, d)) ⁻¹' s).Nonempty}.Countable :=
    countable_setOf_preimage_nonempty_of_ccc (continuous_id.prodMk continuous_const)
      hX (fun s h ↦ (ho s h).1) hd
  refine (hc.biUnion fun d _ ↦ hs d).mono ?_
  intro s h
  obtain ⟨d, ⟨⟨x, y⟩, hxy, rfl⟩, hd⟩ := dense_iff_inter_open.mp hD _
    (isOpenMap_snd s (ho s h).1) ((ho s h).2.image _)
  exact mem_iUnion₂.mpr ⟨y, hd, h, x, hxy⟩

/-- The same product theorem with the separable factor first. -/
theorem ccc_prod_of_separable_left [SeparableSpace X]
    (hY : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ccc_of_continuous_surjective continuous_swap Prod.swap_surjective
    (ccc_prod_of_separable_right hY)

end TopologyByExample
