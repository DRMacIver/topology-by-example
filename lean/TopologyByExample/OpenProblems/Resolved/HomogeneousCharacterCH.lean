/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.Theorems.DeLaVega
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Homogeneous compacta of small cardinality under CH

By Čech–Pospíšil, a nonempty compactum of size at most ℵ₁ has a point of
countable character. Homogeneity transfers this to every point. Under CH the
cardinality bound follows from de la Vega's theorem in countable tightness,
or from the image cardinality estimate in countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.HomogeneousCharacterCH

open CompactHausdorff

private theorem first {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hh : IsHomogeneousSpace X) (hw : #X ≤ ℵ₁) : FirstCountableTopology X := by
  constructor
  intro x
  have : Nonempty X := ⟨x⟩
  by_contra hn
  apply (cantor ℵ₁).not_ge
  refine (CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
    (X := X) aleph0_lt_aleph_one.le ?_).trans hw
  intro y
  refine aleph_one_le_iff.mpr (lt_of_not_ge fun hy => hn ?_)
  obtain ⟨e, he⟩ := hh y x
  have := (localCharacter_le_aleph0_iff_isCountablyGenerated y).mp hy
  rw [← he, ← e.map_nhds_eq]
  infer_instance

/-- TBE-OP-0189 holds under CH by de la Vega and Čech–Pospíšil. -/
theorem tight (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheoreticFlagship.ArhangelskiiHomogeneousCtFirstCountable := by
  intro X _ _ _ hh _
  exact first hh ((Solutions.TbeOp0080.mk_le_continuum_of_isHomogeneousSpace hh).trans_eq h)

/-- TBE-OP-0406 follows since sequential spaces have countable tightness. -/
theorem sequential (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.ArhangelskiiP3HomogeneousSequentialCompactFirstCountable := by
  intro X _ hc ht hh _
  exact tight h X hc ht hh sequential_countablyTight

/-- TBE-OP-2205 follows under CH from first countability. -/
theorem tightFrechet (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    RecentProgress3Part1.MaHomogeneousCompactCountablyTightIsFrechet := by
  intro X _ hc ht hh hct
  have := tight h X hc ht hh hct
  infer_instance

/-- TBE-OP-1367 follows under CH from first countability. -/
theorem sequentialFrechet (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    RecentProgress3Part1.HomogeneousCompactSequentialIsFrechetZfc := by
  intro X _ hc ht hh hs
  have := sequential h X hc ht hh hs
  infer_instance

/-- TBE-OP-0401 holds under CH by the cardinality bound for images of countable π-weight. -/
theorem sequence (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch18To37.VanMillCountablePiWeightHomogeneousCompactConvergentSequence := by
  intro X _ _ _ _ hp hh
  obtain ⟨P, hP, hcard⟩ := Solutions.TbeOp4715.exists_isPiBase_mk_eq_topPiWeight (X := X)
  have : Countable P := mk_le_aleph0_iff.mp (hcard.le.trans hp)
  choose p hmem using fun U : P => (hP.1 _ U.property).2
  have : SeparableSpace X := by
    refine ⟨range p, countable_range _, dense_iff_inter_open.mpr ?_⟩
    intro V hv hvn
    obtain ⟨U, hu, hsub⟩ := hP.2 V hv hvn
    exact ⟨p ⟨U, hu⟩, hsub (hmem ⟨U, hu⟩), mem_range_self _⟩
  obtain ⟨B, hb, hc⟩ := (separable_regular_weightAtMostContinuum (X := X)).out
  have hw := (Solutions.TbeOp3216.topWeight_le_of_isTopologicalBasis hb).trans hc
  have hm := Solutions.TbeOp0791.mk_le_continuum hh continuous_id Function.surjective_id hw hp
  have := first hh (hm.trans_eq h)
  exact seqCompact_infinite_hasNontrivialConvergentSequence Infinite.not_finite

end TopologyByExample.OpenProblems.Resolved.HomogeneousCharacterCH
