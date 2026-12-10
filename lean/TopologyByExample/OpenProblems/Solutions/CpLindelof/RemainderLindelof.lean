/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Detecting Lindelöfness using compact coordinate images

Extend an open cover to the Stone–Čech compactification and project its uncovered set
away from the original space. In a countable coordinate image the open complement
of the projected set is σ-compact. Its inverse image gives a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

/-- If countably many compactified coordinates separate the original space from every
compact part of its remainder, the original space is Lindelöf. -/
theorem lindelof_of_separated_models {Y : Type} [TopologicalSpace Y] [T35Space Y]
    (sep : ∀ P : Set (StoneCech Y), IsClosed P → (∀ y, stoneCechUnit y ∉ P) →
      ∃ D : Set (CpSpace (StoneCech Y)), D.Countable ∧
        ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p) : LindelofSpace Y := by
  classical
  constructor
  apply isLindelof_of_countable_subcover
  intro J U openU covU
  choose V openV pre using fun j ↦ isInducing_stoneCechUnit.isOpen_iff.mp (openU j)
  let P := (⋃ j, V j)ᶜ
  have rem (y : Y) : stoneCechUnit y ∉ P := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (covU (mem_univ y))
    exact fun hn ↦ hn (mem_iUnion.mpr ⟨j, (pre j ▸ hj : y ∈ stoneCechUnit ⁻¹' V j)⟩)
  obtain ⟨D, count, apart⟩ := sep P (isOpen_iUnion openV).isClosed_compl rem
  let W : Set (Image D) := (project D '' P)ᶜ
  have wo : IsOpen W := ((isOpen_iUnion openV).isClosed_compl.isCompact.image
    (project D).continuous).isClosed.isOpen_compl
  have : Countable D := count.to_subtype
  have : SecondCountableTopology (Image D) := modelSecond D
  have : LocallyCompactSpace W := wo.locallyCompactSpace
  have ws : IsSigmaCompact W := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  obtain ⟨K, kc, un⟩ := ws
  have pull : IsLindelof (project D ⁻¹' W) := by
    rw [← un, preimage_iUnion]
    exact isLindelof_iUnion fun i ↦
      ((kc i).isClosed.preimage (project D).continuous).isCompact.isLindelof
  have away : project D ⁻¹' W ⊆ ⋃ j, V j := by
    intro p hp
    by_contra h
    exact hp ⟨p, h, rfl⟩
  obtain ⟨F, cnt, cf⟩ := pull.elim_countable_subcover V openV away
  refine ⟨F, cnt, fun y _ ↦ ?_⟩
  have hy : project D (stoneCechUnit y) ∈ W := by
    rintro ⟨p, hp, he⟩
    exact apart y p hp he.symm
  obtain ⟨j, hF, hj⟩ := mem_iUnion₂.mp (cf (show stoneCechUnit y ∈ project D ⁻¹' W from hy))
  exact mem_iUnion₂.mpr ⟨j, hF, pre j ▸ (show y ∈ stoneCechUnit ⁻¹' V j from hj)⟩

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
