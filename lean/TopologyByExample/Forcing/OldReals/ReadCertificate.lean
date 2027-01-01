/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Certificate
public import TopologyByExample.Forcing.OldReals.ReadSentence
import TopologyByExample.Forcing.OldReals.ReadExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A joint certificate including reading by clopen events

A single model witnesses all hypotheses used in the two constructions
with random reals. The existential quantifiers on families of old
reals in the two principles can be kept separate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel CardinalCharacteristics CTM.Witnesses

/-- Relative consistency in the project's countable transitive model framework. -/
theorem consistent_read : Nonempty (ConsistentWithZFC (Alpha.RandomPrinciples ∧ Readable)) := by
  obtain ⟨M, N, hs, hd, hl, hc, hb, hn, hr⟩ := extensions_read
  have h₁ := witnesses (N := N)
    (OldIn.of_extension hs (hs (powersetIn_mem omega_mem)) (hs omegaFunsIn_mem) hd hl) hc hb hn
  have h₂ : N.Witnesses Readable :=
    of_sentence ReadableIn.hasSentence ReadableIn.univ_iff (ReadableIn.of_extension hs hd hr)
  exact (h₁.and h₂).consistent

assert_standard_axioms consistent_read

end TopologyByExample.Forcing.OldReals
