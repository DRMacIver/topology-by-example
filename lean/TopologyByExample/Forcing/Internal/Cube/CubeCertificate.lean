/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Ambient
public import TopologyByExample.Forcing.Internal.Compacta.Independent
public import TopologyByExample.Forcing.Internal.Cube.Splitting
public import TopologyByExample.Theorems.CantorCubeSequences
import TopologyByExample.Forcing.Internal.Cube.Forcing
import TopologyByExample.Forcing.Internal.Cube.Sentences
import TopologyByExample.Forcing.Ambient.Cardinals

/-!
# The ordinary Cantor cube and the internal forcing calculation

The sentence used for independence literally asserts sequential compactness of the
cube with its product topology in the interpreting model. In the full universe any
representation of an index type also identifies the internal splitting threshold
with the usual cardinal inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Set Cardinal CardinalCharacteristics

/-- The internal small splitting family assertion has the expected cardinal meaning. -/
theorem smallSplitting_univ {ι : Type} {I : ZFSet.{0}} (c : UniverseCode ι I) :
    SmallSplitting univ I ↔ splittingNumber ≤ #ι := by
  have h := (seqCompact_cube_iff_not_splitting (Set.mem_univ I)).symm.trans
    ((seqCompact_univ c).trans (seqCompactSpace_cantorCube_iff ι))
  exact not_iff_not.mp (h.trans not_le.symm)

/-- Sequential compactness of the Cantor cube on the first uncountable ordinal is
independent, with the topological sentence itself interpreted in the two models. -/
theorem seqCompact_alephOne_independent :
    Nonempty (IndependentOfZFC (SeqCompactSpace ((Ordinal.omega.{0} 1).ToType → Bool))) := by
  refine Internal.independent_of_models seqCompact_alephOne_cube_sentence
    (seqCompact_univ (UniverseCode.ord aleph1In_univ)) exists_ctm_seqCompact ?_
  obtain ⟨N, -, hs, -⟩ := exists_ctm_not_T.{0}
  exact ⟨N, fun h ↦ (seqCompact_alephOne_cube_iff _).mp h hs⟩

end TopologyByExample.Forcing.InternalCube
