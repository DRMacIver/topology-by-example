/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CountablyParacompactCwh

/-!
# Watson: under `♢`, first-countable countably paracompact spaces are collectionwise Hausdorff

Watson (Trans. Amer. Math. Soc. 290 (1985), Theorem 1 with Lemmas 2(a) and 3) showed that `V = L`
makes first-countable countably paracompact spaces collectionwise Hausdorff, and that every
closed discrete set in such a space is then separated. The main library proves the two instances
needed here from Fleissner's `♢` for stationary systems
(`CountablyParacompactCwh.diamondStat_aleph_one_countablyParacompact_firstCountable_separated` and
`CountablyParacompactCwh.exists_disjoint_nonempty_open_family_of_closedDiscrete`), which is
certified by `TopologyByExample.Forcing.diamondForStationarySystemsIndependentOfZFC`. This file
applies them to TBE-OP-3689 (closed discrete sets of size `ℵ₁` are separated) and TBE-OP-4256
(extent at most cellularity).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.WatsonCountablyParacompactCwh

open TopologyByExample.OrdinalCombinatorics Cardinal

/-- TBE-OP-3689: under `♢` for stationary systems, every closed discrete set of size at most `ℵ₁`
in a first-countable Hausdorff countably paracompact space is separated by disjoint open sets. -/
theorem op3689 (h : DiamondForStationarySystems) :
    Opit1SetTheoretic.WatsonDiamondStarCountablyParacompactFcAlephOneCwh := by
  intro X _ h2 hfc hcp D hDc hDd hD
  have := h2
  have := hfc
  have := hcp
  exact CountablyParacompactCwh.diamondStat_aleph_one_countablyParacompact_firstCountable_separated
    (h ℵ₁ Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one) hDc hDd hD

/-- TBE-OP-4256: under `♢` for stationary systems, `e(X) ≤ c(X)` (up to `ℵ₀`) for every
first-countable Hausdorff countably paracompact space. If the cellularity `μ` (at least `ℵ₀`) were
below the extent, a closed discrete set of the regular size `μ⁺` would give `μ⁺` disjoint nonempty
open sets, contradicting the bound `μ`. -/
theorem op4256 (h : DiamondForStationarySystems) :
    Opit1SetTheoretic.WatsonInjectiveContinuumCountablyParacompactFcExtentLeCellularity := by
  intro X _ h2 hfc hcp
  have := h2
  have := hfc
  have := hcp
  by_contra hlt
  rw [not_le] at hlt
  set μ : Cardinal.{0} := max ℵ₀ (topCellularity X) with hμdef
  have hμ : ℵ₀ ≤ μ := le_max_left _ _
  have hμext : μ < topExtent X := by
    rcases lt_max_iff.1 hlt with h1 | h1
    · exact absurd h1 (not_lt.2 hμ)
    · exact h1
  have hne : {κ : Cardinal.{0} | ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = κ}.Nonempty :=
    ⟨_, ∅, isClosed_empty, (inferInstance : DiscreteTopology (∅ : Set X)).isDiscrete, rfl⟩
  obtain ⟨_, ⟨D, hDc, hDd, rfl⟩, hlt'⟩ := exists_lt_of_lt_csSup hne hμext
  have hκinf : ℵ₀ < Order.succ μ := lt_of_le_of_lt hμ (Order.lt_succ μ)
  have hreg : (Order.succ μ).IsRegular := Cardinal.isRegular_succ hμ
  obtain ⟨D', hD'D, hD'card⟩ := Cardinal.le_mk_iff_exists_subset.1 (Order.succ_le_of_lt hlt')
  obtain ⟨𝒰, h𝒰, h𝒰d, h𝒰card⟩ :=
    CountablyParacompactCwh.exists_disjoint_nonempty_open_family_of_closedDiscrete hκinf hreg
      (h _ hκinf hreg) (FirstCountableCwh.isClosed_of_subset_of_isDiscrete hDc hDd hD'D)
      (hDd.mono hD'D) hD'card
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨#(Set X), ?_⟩
    rintro _ ⟨𝒰, -, -, rfl⟩
    exact Cardinal.mk_set_le 𝒰
  have hle : Order.succ μ ≤ topCellularity X :=
    h𝒰card ▸ le_csSup hbdd ⟨𝒰, h𝒰, h𝒰d, rfl⟩
  exact absurd (hle.trans (le_max_right _ _)) (not_le.2 (Order.lt_succ μ))

end TopologyByExample.OpenProblems.Solutions.WatsonCountablyParacompactCwh
