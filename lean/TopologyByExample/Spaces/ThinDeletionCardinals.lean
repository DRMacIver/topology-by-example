/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionCharacter
public import TopologyByExample.Spaces.ThinDeletionDensity
public import TopologyByExample.Theorems.CountableSpread

/-!
# Consequences of the cardinal computations

Translate the cardinal equalities to familiar topological properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem hereditary [HereditarilyLindelofSpace X] :
    HereditarilyLindelofSpace (Space X ℵ₀) := by
  apply hereditaryLindelof_countable_iff.mp
  exact (subcover_bound.trans (max_le le_rfl le_rfl)).antisymm
    (aleph0_le_hereditaryLindelof _)

variable [PolishSpace X] [Uncountable X]

theorem no_lindelof (hk : ℵ₀ < κ) : ¬LindelofSpace (Space X κ) := by
  rw [← lindelofDegree_eq_aleph0_iff, covering.2.2.1]
  exact (lt_min (hk.trans_le (le_max_right _ _)) aleph0_lt_continuum).ne'

theorem no_spread (hk : ℵ₀ < κ) : ¬CountableSpread (Space X κ) := by
  intro h
  obtain ⟨D, -, hd, he⟩ := large_discrete (X := X) (κ := κ)
  exact (lt_min (hk.trans_le (le_max_right _ _)) aleph0_lt_continuum).not_ge
    (he.ge.trans (le_aleph0_iff_set_countable.mpr (h.out D hd)))

theorem no_hs : ¬HereditarilySeparableSpace (Space X κ) := by
  rw [← hereditaryDensity_countable_iff, density]
  exact (lt_min ((le_max_left _ _).trans_lt (Order.lt_succ _)) aleph0_lt_continuum).ne'

theorem discrete_full (h : 𝔠 ≤ κ) :
    ∃ D : Set (Space X κ), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hc, hd, he⟩ := large_discrete (X := X) (κ := κ)
  exact ⟨_, hc, hd, (le_min (h.trans (le_max_right _ _)) le_rfl).trans he.ge⟩

theorem discrete_below (h : κ < 𝔠) :
    ¬∃ D : Set (Space X κ), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hm⟩
  have := hm.trans (mk_le_extent hc hd)
  rw [covering.1] at this
  exact (max_lt aleph0_lt_continuum h).not_ge (this.trans (min_le_left _ _))

theorem small_weight : WeightAtMostContinuum (Space X ℵ₀) :=
  weight_le_continuum_iff.mp weight_countable.le

theorem full_weight (h : 𝔠 ≤ κ) : WeightAtMostContinuum (Space X κ) :=
  weight_le_continuum_iff.mp (weight_full h).le

end TopologyByExample.ThinDeletion
