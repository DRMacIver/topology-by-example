/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Lindelöf degrees for covers of finite sets and of compact sets

Allow the whole space in a cover. A cover containing it has a one-member
subcover of either kind, so the countable cases agree with the conventions
for the corresponding cover games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- Degree for the covering test corresponding to `k`, with an infinite minimum. -/
def coverDegree (k : Kind) (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  coverReduction (X := X) (Covers k) (Covers k)

/-- The least infinite bound on the size of an ω-subcover of an open ω-cover. -/
def omegaLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  coverDegree .omega X

/-- The least infinite bound on the size of a k-subcover of an open k-cover. -/
def kLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  coverDegree .compact X

/-- Every covering degree has an infinite minimum. -/
theorem aleph0_le_coverDegree (k : Kind) (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ coverDegree k X := le_max_left _ _

/-- The infinite minimum for the ω-Lindelöf degree. -/
theorem aleph0_le_omegaLindelofDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ omegaLindelofDegree X := aleph0_le_coverDegree _ _

/-- The infinite minimum for the k-Lindelöf degree. -/
theorem aleph0_le_kLindelofDegree (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ kLindelofDegree X := aleph0_le_coverDegree _ _

/-- Test a covering degree against an infinite bound. -/
theorem coverDegree_le_iff {k : Kind} (hκ : ℵ₀ ≤ κ) :
    coverDegree k X ≤ κ ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → Covers k U →
      ∃ V ⊆ U, #V ≤ κ ∧ Covers k V :=
  coverReduction_le_iff (fun _ ↦ id) hκ

/-- Whole-space members can always be handled separately. -/
theorem coverDegree_eq_aleph0_iff {k : Kind} (hk : k ≠ .point) :
    coverDegree k X = ℵ₀ ↔ CountableSubcover k X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_coverDegree _ _), coverDegree_le_iff le_rfl]
  constructor
  · intro h
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hm, hc⟩ := h U hu.2.1 hu.2.2.2
    exact ⟨V, hv, le_aleph0_iff_set_countable.mp hm, hc⟩
  · intro h U ho hc
    by_cases hU : univ ∈ U
    · exact ⟨{univ}, singleton_subset_iff.mpr hU,
        le_aleph0_iff_set_countable.mpr (countable_singleton _),
        fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩⟩
    have ht : k.target (∅ : Set X) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact finite_empty
      | compact => exact isCompact_empty
    obtain ⟨u, hu, _⟩ := hc _ ht
    obtain ⟨V, hv, hm, hV⟩ := h.out U ⟨⟨u, hu⟩, ho, fun _ ↦ hU, hc⟩
    exact ⟨V, hv, le_aleph0_iff_set_countable.mpr hm, hV⟩

/-- Countable ω-Lindelöf degree is the ω-Lindelöf property. -/
theorem omegaLindelofDegree_eq_aleph0_iff :
    omegaLindelofDegree X = ℵ₀ ↔ CountableSubcover .omega X :=
  coverDegree_eq_aleph0_iff (show Kind.omega ≠ .point from by intro h; cases h)

/-- Countable k-Lindelöf degree is the k-Lindelöf property. -/
theorem kLindelofDegree_eq_aleph0_iff :
    kLindelofDegree X = ℵ₀ ↔ CountableSubcover .compact X :=
  coverDegree_eq_aleph0_iff (show Kind.compact ≠ .point from by intro h; cases h)

/-- A cofinal family selects one member of a k-cover for each compactum in it. -/
theorem kLindelofDegree_le_compactCofinality (X : Type u) [TopologicalSpace X] :
    kLindelofDegree X ≤ compactCofinality X := by
  have hκ := aleph0_le_compactCofinality X
  obtain ⟨C, hc, hco, hm⟩ := (compactCofinality_le_iff hκ).mp le_rfl
  refine (coverDegree_le_iff hκ).mpr fun U _ hu ↦ ?_
  choose f hf hs using fun c : C ↦ hu _ (hc _ c.property)
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hm, fun K hK ↦ ?_⟩
  obtain ⟨A, ha, hka⟩ := hco K hK
  exact ⟨_, mem_range_self (f := f) ⟨A, ha⟩, hka.trans (hs ⟨A, ha⟩)⟩

/-- In an anticompact space the finite and compact tests agree. -/
theorem kLindelofDegree_le_omegaLindelofDegree (X : Type u) [TopologicalSpace X]
    [AnticompactSpace X] : kLindelofDegree X ≤ omegaLindelofDegree X := by
  have hκ := aleph0_le_omegaLindelofDegree X
  refine (coverDegree_le_iff hκ).mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, hm, hV⟩ := (coverDegree_le_iff hκ).mp
    (le_refl (coverDegree .omega X)) U ho (fun s hs ↦ hc s (show s.Finite from hs).isCompact)
  exact ⟨V, hv, hm, fun K hk ↦ hV K (AnticompactSpace.finite_of_isCompact K hk)⟩

end TopologyByExample.Cardinals
