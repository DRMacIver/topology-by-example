/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules
public import TopologyByExample.Forcing.CompactPoints.Internal

/-!
# Sequential compacta from sequentially compact families of ultrafilters

Suppose that sequentially compact families of ultrafilters give all points of the compact space
described by a relation of being far, unless there is a free sequence of length `ω₁`. If moreover
countably tight compact Hausdorff spaces are sequentially compact, then they are sequential. This
is the property `A` of `UniverseProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- The principle on families of ultrafilters and the principle `SA` give the property `A`. -/
theorem A_of_seqCompactPointsFull (h : SeqCompactPointsFull) (hs : SA) : A := by
  intro X _ _ _ _
  have := hs X inferInstance inferInstance inferInstance
  exact sequentialSpace_of_seqCompactPointsFull h

/-- The principle on families of ultrafilters and free sequences of pairs of sets for all splitting
relations give the property `A`. -/
theorem A_of_freeSequences (h : SeqCompactPointsFull) (h' : SplittingFarHasFreeSequence) : A :=
  A_of_seqCompactPointsFull h (SA_of_splittingFarHasFreeSequence h')

/-- The internal forms of the two principles in the universe of all sets give the property `A`. -/
theorem A_of_freeSequencesIn (h : Forcing.SeqCompactPointsFullIn (Set.univ : Set ZFSet.{0}))
    (h' : Forcing.SplittingFarHasFreeSequenceIn (Set.univ : Set ZFSet.{0})) : A :=
  A_of_freeSequences (Forcing.seqCompactPointsFullIn_univ_iff.mp h)
    (Forcing.splittingFarHasFreeSequenceIn_univ_iff.mp h')

end TopologyByExample.UniversePrinciple
