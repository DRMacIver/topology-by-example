/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalSquareCorner
public import TopologyByExample.Theorems.CollapseParovicenko
public import TopologyByExample.Theorems.CollapseOnePoint
public import TopologyByExample.Theorems.ClosedImageNormality
public import TopologyByExample.Theorems.PunctureTransfers
public import TopologyByExample.Theorems.ClosedPPointCopies
public import TopologyByExample.Theorems.PPointHomogeneity

/-!
# Under CH every puncture of the remainder is nonnormal

A constructed surjection onto the compact ordinal square has a nowhere
dense P-set as its corner fibre. Collapsing this fibre gives another copy
of the remainder with a P-point whose puncture maps properly onto the
deleted ordinal square. P-point homogeneity and the closed-copy theorem
then give the result at every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample.StoneCechRemainder
open SpecialPoints

/-- A remainder surjection onto the ordinal square has a nonnormal corner-fibre complement. -/
theorem not_normalSpace_corner_complement
    {f : StoneCechRemainder → DeletedOrdinalSquare.Compactification}
    (hf : Continuous f) (hs : Function.Surjective f) :
    ¬NormalSpace ↥((f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)})ᶜ) := by
  intro hn
  let S : Set DeletedOrdinalSquare.Compactification := {(⊤, ⊤)}ᶜ
  let : NormalSpace ↥(f ⁻¹' S) := hn
  have hp := isProperMap_restrictPreimage_of_compact hf S
  have hsur := hs.restrictPreimage S
  have : NormalSpace DeletedOrdinalSquare :=
    normalSpace_of_closed_continuous_surjective hp.continuous hp.isClosedMap hsur
  exact DeletedOrdinalSquare.not_normalSpace this

/-- Under CH at least one P-point has a nonnormal puncture. -/
theorem exists_pPoint_nonnormal_puncture (hCH : continuum.{0} = aleph 1) :
    ∃ p : StoneCechRemainder, IsPPoint p ∧ ¬NormalSpace (Punctured p) := by
  obtain ⟨f, hf, hs, hi⟩ := DeletedOrdinalSquare.exists_surjection_thin_corner hCH
  let F := f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)}
  have hF : IsClosed F := isClosed_singleton.preimage hf
  have hn : F.Nonempty := by
    obtain ⟨x, hx⟩ := hs (⊤, ⊤)
    exact ⟨x, hx⟩
  have hp : IsPSet F := DeletedOrdinalSquare.isPPoint_corner.isPSet_fibre hf hf.isClosedMap
  obtain ⟨⟨e⟩, hpe⟩ := ClosedSetCollapse.exists_homeomorph_remainder hCH hF hn hp hi
  refine ⟨e ∞, hpe.homeomorph e, ?_⟩
  intro hnormal
  let ep := puncturedHomeomorph e ∞
  have : NormalSpace (Punctured (∞ : ClosedSetCollapse.Space F)) := ep.symm.normalSpace
  have : NormalSpace ↥(Fᶜ) := (onePointPunctureHomeomorph ↥(Fᶜ)).symm.normalSpace
  exact not_normalSpace_corner_complement hf hs this

/-- Under CH removing any P-point leaves a nonnormal space. -/
theorem not_normalSpace_pPoint_puncture (hCH : continuum.{0} = aleph 1)
    {p : StoneCechRemainder} (hp : IsPPoint p) : ¬NormalSpace (Punctured p) := by
  obtain ⟨q, hq, hqn⟩ := exists_pPoint_nonnormal_puncture hCH
  obtain ⟨e, he⟩ := exists_homeomorph_pPoints hCH hp hq
  intro hn
  have hnorm : NormalSpace (Punctured (e p)) := (puncturedHomeomorph e p).normalSpace
  rw [he] at hnorm
  exact hqn hnorm

/-- Assuming CH, deleting any point of the canonical remainder gives a nonnormal space. -/
theorem not_normalSpace_puncture_of_ch (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) : ¬NormalSpace (Punctured p) := by
  obtain ⟨K, hK, ⟨e⟩, hpK, hpp⟩ := exists_closed_pPoint_copy hCH p
  intro hn
  have : NormalSpace (Punctured (⟨p, hpK⟩ : K)) := normalSpace_closed_puncture hK hpK
  have hnorm : NormalSpace (Punctured (e ⟨p, hpK⟩)) :=
    (puncturedHomeomorph e ⟨p, hpK⟩).normalSpace
  exact not_normalSpace_pPoint_puncture hCH (hpp.homeomorph e) hnorm

end TopologyByExample.StoneCechRemainder
