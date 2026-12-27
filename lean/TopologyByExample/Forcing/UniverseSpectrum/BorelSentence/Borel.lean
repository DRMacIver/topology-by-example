/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.BorelConjecture
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Borel's conjecture as a sentence at any universe level

One formula expresses the nested-sequence criterion in all transitive models, at any level of the
hierarchy of universes. So the closed sentence does too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- The same sentence tests the Borel field in every transitive model at this level. -/
theorem borel_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N φ ↔ BorelIn N :=
  HasSentence.of_uniform BorelIn.uniform

end TopologyByExample.Forcing.UniverseProfile
