/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.OpenProblems.Solutions.KnasterRudinBouquetCompactOpen
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet

/-!
# Compact-open inversion fails on the Knaster–Kuratowski bouquets over the named bases

The general theorem
`TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion.not_compactOpenHomeoGroup`
shows that the homeomorphism group of a Knaster–Kuratowski bouquet over an infinite space is not
a topological group in the compact-open topology. This file applies it to the bases of the nine
compact-open group problems for Knaster–Kuratowski bouquets listed below: each base is shown to
be infinite, and the corresponding Proposition is refuted.

This file was written by Claude Haiku 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBouquetsCompactOpen

open TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion

/-- The Balogh space is infinite, since its index type `Set ℕ` is infinite. -/
theorem infinite_balogh : Infinite TopologyByExample.Balogh.Space :=
  Infinite.of_injective (fun a : Set ℕ ↦ (⟨a, 0⟩ : TopologyByExample.Balogh.Space))
    fun _ _ h ↦ congrArg TopologyByExample.Balogh.Layers.index h

/-- The deleted Tychonoff plank is infinite, as the complement of a point in an infinite type. -/
theorem infinite_deletedTychonoffPlank :
    Infinite TopologyByExample.DeletedTychonoffPlank :=
  Set.infinite_coe_iff.mpr (Set.Finite.infinite_compl (Set.finite_singleton _))

/-- The Tychonoff corkscrew is infinite: it contains a copy of the deleted Tychonoff plank. -/
theorem infinite_tychonoffCorkscrew : Infinite TopologyByExample.TychonoffCorkscrew.Space := by
  have := infinite_deletedTychonoffPlank
  exact Infinite.of_injective
    (fun y : TopologyByExample.DeletedTychonoffPlank ↦
      (TopologyByExample.DoubleJones.Space.point 0 y : TopologyByExample.TychonoffCorkscrew.Space))
    fun _ _ h ↦ by simpa using h

/-- The deleted Tychonoff corkscrew is infinite, as the complement of a point. -/
theorem infinite_deletedTychonoffCorkscrew :
    Infinite TopologyByExample.DeletedTychonoffCorkscrew.Space := by
  have := infinite_tychonoffCorkscrew
  exact Set.infinite_coe_iff.mpr (Set.Finite.infinite_compl (Set.finite_singleton _))

/-- TBE-OP-5987: compact-open inversion fails on the Knaster–Kuratowski bouquet over the
Balogh space. -/
theorem op5987 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterBaloghBouquet := by
  have := infinite_balogh
  exact not_compactOpenHomeoGroup (D := TopologyByExample.Balogh.Space)

/-- TBE-OP-5988: compact-open inversion fails on the Knaster–Kuratowski bouquet over Bing's
example H. -/
theorem op5988 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterBingHBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.BingExampleH.Space)

/-- TBE-OP-5989: compact-open inversion fails on the Knaster–Kuratowski bouquet over the deleted
Tychonoff corkscrew. -/
theorem op5989 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterDeletedCorkscrewBouquet := by
  have := infinite_deletedTychonoffCorkscrew
  exact not_compactOpenHomeoGroup (D := TopologyByExample.DeletedTychonoffCorkscrew.Space)

/-- TBE-OP-5990: compact-open inversion fails on the Knaster–Kuratowski bouquet over the deleted
Tychonoff plank. -/
theorem op5990 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterDeletedPlankBouquet := by
  have := infinite_deletedTychonoffPlank
  exact not_compactOpenHomeoGroup (D := TopologyByExample.DeletedTychonoffPlank)

/-- TBE-OP-5992: compact-open inversion fails on the Knaster–Kuratowski bouquet over `ω₁`. -/
theorem op5992 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOneBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.OmegaOne)

/-- TBE-OP-5993: compact-open inversion fails on the Knaster–Kuratowski bouquet over the one-point
compactification of `ω₁`. -/
theorem op5993 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOnePlusOneBouquet :=
  not_compactOpenHomeoGroup (D := OnePoint TopologyByExample.OmegaOne)

/-- TBE-OP-5994: compact-open inversion fails on the Knaster–Kuratowski bouquet over the sum of
`ω₁` and the Tychonoff plank. -/
theorem op5994 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOneTychonoffBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.OmegaOneSumTychonoffPlank)

/-- TBE-OP-5996: compact-open inversion fails on the Knaster–Kuratowski bouquet over the Tychonoff
corkscrew. -/
theorem op5996 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterTychonoffCorkscrewBouquet := by
  have := infinite_tychonoffCorkscrew
  exact not_compactOpenHomeoGroup (D := TopologyByExample.TychonoffCorkscrew.Space)

/-- TBE-OP-5997: compact-open inversion fails on the Knaster–Kuratowski bouquet over the Tychonoff
plank. -/
theorem op5997 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterTychonoffPlankBouquet :=
  not_compactOpenHomeoGroup (D := OnePoint TopologyByExample.OmegaOne × OnePoint ℕ)

end TopologyByExample.OpenProblems.Solutions.KnasterBouquetsCompactOpen

end
