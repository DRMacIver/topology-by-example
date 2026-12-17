/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Tactic.TypeStar

/-!
# Cardinality bound for ccc submetrizable spaces

Every submetrizable topological space satisfying the countable chain condition has cardinality at
most `𝔠` (and hence at most `2 ^ 𝔠`): any coarser metrizable topology inherits the countable chain
condition, is Hausdorff and first-countable, and therefore has cardinality at most `𝔠` by the
Hajnal–Juhász inequality (`cardinal_le_continuum_of_ccc_firstCountable`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

/-- Every submetrizable space satisfying the countable chain condition has cardinality at most
`𝔠`. -/
theorem cardinal_le_continuum_of_ccc_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [hSub : SubmetrizableSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 := by
  obtain ⟨t, hle, hMet⟩ := hSub.exists_metrizable_le
  let _ : TopologicalSpace X := t
  have _ : MetrizableSpace X := hMet
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hccc_t : ∀ S : Set (Set X), (∀ s ∈ S, @IsOpen X t s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun S hS hpd ↦ hccc S (fun s hs ↦ ⟨hle s (hS s hs).1, (hS s hs).2⟩) hpd
  exact @HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable X t
    inferInstance inferInstance hccc_t

/-- Every submetrizable space satisfying the countable chain condition has cardinality at most
`2 ^ 𝔠`. -/
theorem cardinal_le_two_pow_continuum_of_ccc_submetrizable {X : Type*} [TopologicalSpace X]
    [SubmetrizableSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 2 ^ 𝔠 :=
  (cardinal_le_continuum_of_ccc_submetrizable hccc).trans (Cardinal.cantor 𝔠).le

end TopologyByExample
