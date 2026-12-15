/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# Exact equivalences between duplicate open problem statements

This module establishes three exact logical equivalences between independently recorded open
problems:

* `TBE-OP-0091` (`WeaklyInfiniteDimCompactMetricIsCSpace`) is equivalent to `TBE-OP-0090`
  (`PolTorunczykWeaklyInfiniteDimCompactHasPropertyC`), because `RecentProgress3Part1.IsCSpace`
  and `RecentProgress2.HasPropertyC` are identical up to the formulation of pairwise disjointness.
* `TBE-OP-0411` (`ArhangelskiiZeroDimCompactProductHomogeneous`) is equivalent to `TBE-OP-0400`
  (`KunenEveryZdCompactumFactorOfHomogeneous`), because the empty space trivially witnesses the
  conclusion with `Y = PUnit`.
* `TBE-OP-0741` (`NyikosBoundedCardLocallyCompactFcCc`) is equivalent to the negation of
  `TBE-OP-0589` (`PearlA12FirstCountableLocallyCompactCCArbitrarilyLarge`), because boundedness
  of cardinalities is the negation of having arbitrarily large cardinalities.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv2

public section

private theorem hasPropertyC_iff_isCSpace {X : Type*} [TopologicalSpace X] :
    RecentProgress2.HasPropertyC X ↔ RecentProgress3Part1.IsCSpace X := by
  constructor
  · intro h 𝒰 h𝒰
    obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
    refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ⟨(h𝒱 n).1 V hV, (h𝒱 n).2.1 V hV⟩, ?_⟩, hcov⟩
    intro U hU V hV hne
    exact (h𝒱 n).2.2 (show (⟨U, hU⟩ : 𝒱 n) ≠ ⟨V, hV⟩ from
      fun heq ↦ hne (congrArg Subtype.val heq))
  · intro h 𝒰 h𝒰
    obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
    refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ((h𝒱 n).1 V hV).1,
      fun V hV ↦ ((h𝒱 n).1 V hV).2, ?_⟩, hcov⟩
    intro V₁ V₂ hne
    exact (h𝒱 n).2 V₁.property V₂.property fun heq ↦ hne (Subtype.ext heq)

/-- `TBE-OP-0091` is equivalent to `TBE-OP-0090`. -/
theorem op0091_iff_op0090 :
    RecentProgress3Part1.WeaklyInfiniteDimCompactMetricIsCSpace ↔
      RecentProgress2.PolTorunczykWeaklyInfiniteDimCompactHasPropertyC := by
  constructor
  · intro h X _ hC hM hW
    exact hasPropertyC_iff_isCSpace.mpr (h X hC hM hW)
  · intro h X _ hC hM hW
    exact hasPropertyC_iff_isCSpace.mp (h X hC hM hW)

/-- `TBE-OP-0411` is equivalent to `TBE-OP-0400`. -/
theorem op0411_iff_op0400 :
    QagtPartQ2.ArhangelskiiZeroDimCompactProductHomogeneous ↔
      Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ _ hC hT hZ
    exact h X hC hT hZ
  · intro h X _ hC hT hZ
    by_cases hne : Nonempty X
    · exact h X hne hC hT hZ
    · refine ⟨PUnit, inferInstance, ⟨PUnit.unit⟩, inferInstance, inferInstance, ?_⟩
      intro x _
      exact (hne ⟨x.1⟩).elim

/-- `TBE-OP-0741` is equivalent to the negation of `TBE-OP-0589`. -/
theorem op0741_iff_not_op0589 :
    Opit2Ch18To37.NyikosBoundedCardLocallyCompactFcCc ↔
      ¬PearlTopologyProceedings1.PearlA12FirstCountableLocallyCompactCCArbitrarilyLarge := by
  constructor
  · rintro ⟨κ, hκ⟩ hP
    obtain ⟨X, _, hT2, hFC, hLC, hCC, hcard⟩ := hP (Order.succ κ)
    exact (Order.lt_succ κ).not_ge (hcard.trans (hκ X hT2 hLC hFC hCC))
  · intro hP
    by_contra hN
    apply hP
    intro κ
    have h1 : ¬∀ (X : Type) [TopologicalSpace X],
        T2Space X → LocallyCompactSpace X → FirstCountableTopology X →
        CountablyCompactSpace X → #X ≤ κ := fun h ↦ hN ⟨κ, h⟩
    push Not at h1
    obtain ⟨X, inst, hT2, hLC, hFC, hCC, hlt⟩ := h1
    exact ⟨X, inst, hT2, hFC, hLC, hCC, hlt.le⟩

end

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv2
