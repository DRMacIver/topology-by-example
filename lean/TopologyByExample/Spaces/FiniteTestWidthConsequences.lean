/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestWeight

/-!
# Sizes of closed discrete subsets

The isolated rows at a single height suffice whenever the required
cardinality exceeds the countable bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal Cardinals

variable (D : Data)

open Space

variable [Nonempty D.I] [Nonempty D.K]

theorem closed_discrete (hw : 𝔠 ≤ D.width) :
    ∃ A : Set D.Space, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  have ha : 𝔠 ≤ max #D.I #D.K :=
    (le_max_iff.mp hw).resolve_left aleph0_lt_continuum.not_ge
  exact ⟨D.singles, D.singles_closed, D.singles_discrete, ha.trans D.singles_size⟩

theorem no_closed_discrete (hw : D.width < 𝔠) :
    ¬ ∃ A : Set D.Space, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  rintro ⟨A, _, _, ha⟩
  exact hw.not_ge ((ha.trans (mk_set_le _)).trans_eq D.cardinality)

theorem not_ccc (hw : ℵ₀ < D.width) :
    ¬ ∀ S : Set (Set D.Space), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ hw.ne ((cellularity_eq_aleph0_iff.mpr h).symm.trans D.cellularity_eq)

theorem countable_of_width (h : D.width = ℵ₀) : Countable D.Space :=
  mk_le_aleph0_iff.mp (D.cardinality.trans h).le

theorem size_eq {κ : Cardinal.{0}} (h : D.width = κ) : #D.Space = κ :=
  D.cardinality.trans h

theorem size_iff {κ : Cardinal.{0}} : #D.Space = κ ↔ D.width = κ := by
  rw [D.cardinality]

theorem not_small (h : 2 ^ 𝔠 < D.width) : ¬ #D.Space ≤ 2 ^ 𝔠 :=
  fun he ↦ h.not_ge (D.cardinality.ge.trans he)

end TopologyByExample.FiniteTests.Data
