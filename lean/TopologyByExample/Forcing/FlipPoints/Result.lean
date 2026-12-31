/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoinChains.Result
public import TopologyByExample.Forcing.FlipPoints.Last
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Three point principles and unpredictability under GCH

The bit stages can be interleaved with the stages for point families and
compacta. The common trace argument extends to the entire iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel ProperIteration NoNewReals

/-- A model of GCH and all three point principles with the unpredictability principle. -/
theorem exists_gch_points_unpredictable :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
        CoherentNormality.UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, o, hs, -, h, he, ht, hfinal⟩ := CoinChains.exists_iteration hg
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (full S).one_mem_P
  obtain ⟨g, p, f, s⟩ := hfinal G hG
  exact ⟨_, g, p, f, s, unpredictable_last hs h he ht hG⟩

assert_standard_axioms exists_gch_points_unpredictable

end TopologyByExample.Forcing.FlipPoints
