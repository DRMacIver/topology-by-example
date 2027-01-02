/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Threshold
public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.FormulaMeta.Comprehension

/-!
# Uniform formulas for the binary cube

The topology itself is a uniform term depending only on the index set. Both tests for
sequential compactness at the first uncountable ordinal give sentences in the language
of set theory. The topology and carrier are recomputed by the interpreting model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel
open Internal (OnTail)

derive_zf Agrees
derive_zf cylinder
derive_zf limit unfolding OnTail
derive_zf Column
derive_zf columns
derive_zf opens
derive_zf Converges unfolding OnTail
derive_zf SeqCompact
derive_zf SmallSplitting

/-- One sentence tests coordinatewise convergence of subsequences at `ω₁`. -/
theorem seqCompact_alephOne_sentence :
    HasSentence.{u} fun M _ ↦ SeqCompact M (aleph1In M) :=
  HasSentence.of_uniform (by uform_auto)

/-- One sentence tests topological sequential compactness of the `ω₁` cube. -/
theorem seqCompact_alephOne_cube_sentence :
    HasSentence.{u} fun M _ ↦
      Internal.SeqCompact M (powersetIn M (aleph1In M)) (opens M (aleph1In M)) :=
  HasSentence.of_uniform (by uform_auto)

/-- The splitting threshold for all index sets is a sentence. -/
theorem seqCompact_iff_sentence :
    HasSentence.{u} fun M _ ↦ ∀ I ∈ M,
      Internal.SeqCompact M (powersetIn M I) (opens M I) ↔ ¬ SmallSplitting M I :=
  HasSentence.of_uniform (by uform_auto)

end TopologyByExample.Forcing.InternalCube
