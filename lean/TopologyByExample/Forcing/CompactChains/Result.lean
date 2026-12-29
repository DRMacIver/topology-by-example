/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Compact
public import TopologyByExample.Forcing.CompactChains.Last.Splitting
public import TopologyByExample.Forcing.LabelCovers.Result
public import TopologyByExample.Forcing.LabelCovers.Sentence
public import TopologyByExample.Forcing.Tracked.Higher.Model
public import TopologyByExample.Forcing.Tracked.OnePoint.Result
public import TopologyByExample.Forcing.Tracked.Selections.Bridge
public import TopologyByExample.Forcing.Tracked.Selections.Sentence
public import TopologyByExample.Forcing.Tracked.Sentence
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.VariableLadders.Result
public import TopologyByExample.Forcing.VariableLadders.Sentence
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.GCH
import TopologyByExample.Forcing.Tracked.Final
import TopologyByExample.Forcing.Tracked.Ground
import TopologyByExample.Forcing.Tracked.Iteration.Result

/-!
# Two free sequence principles under CH

Run the paired iteration over a constructible ground model. The last
model has CH, no Souslin trees, and both principles on far relations.
A second choice of the point stages preserves a perfectly normal,
countably compact noncompact space at the same time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CompactPoints.Cells

/-- The two principles on far relations hold together with GCH and Souslin's hypothesis. -/
theorem exists_gch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis true).Holds N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hl⟩ := exists_pairBook hg
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hch := gchIn_implies_chIn hg
  obtain ⟨hc, ht⟩ := last_model hb hch hG
  have hg' := (noNew_iteration hb _).gchIn_of_small hG hg
    ((pic hb).aleph2CC hch) (small_conditions hb hch _ _)
  exact ⟨_, hg', holds_continuumHypothesis hc true (iff_of_true rfl ht),
    splitting hb hch hl hG, compact hb hch hl hG⟩

assert_standard_axioms exists_gch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn

/-- The two principles on far relations hold together with CH and Souslin's hypothesis. -/
theorem exists_ch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn :
    ∃ N : CTM.{u}, (continuumHypothesis true).Holds N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier :=
  exists_gch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn.imp fun _ h ↦ h.2

assert_standard_axioms exists_ch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn

/-- The two free sequence principles and a clopen witness to failure of compactness
hold in the same model of GCH. -/
theorem exists_gch_points_noncompact :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ Tracked.NoncompactIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hc, hl⟩ := Tracked.exists_space hd (gchIn_implies_chIn hg)
  obtain ⟨N, hN, hF, hS, hT', hc'⟩ := Tracked.exists_last_gch (M := M) hg hT hc hl
  exact ⟨N, hN, hF, hS, Tracked.noncompactIn_of_close hT' hc'⟩

assert_standard_axioms exists_gch_points_noncompact

/-- The two free sequence principles and a clopen witness to failure of compactness
hold in the same model of CH. -/
theorem exists_ch_points_noncompact :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ Tracked.NoncompactIn N.carrier :=
  exists_gch_points_noncompact.imp fun _ ⟨hg, hr⟩ ↦ ⟨gchIn_implies_chIn hg, hr⟩

assert_standard_axioms exists_ch_points_noncompact

end TopologyByExample.Forcing.UniverseProfile
