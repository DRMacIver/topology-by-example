/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Certificate
public import TopologyByExample.Forcing.OldReals.ReadSentence
import TopologyByExample.Forcing.OldReals.ReadExtension
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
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

open scoped Cardinal

/-- Relative consistency in the project's countable transitive model framework. -/
theorem consistent_read : Nonempty (ConsistentWithZFC
    (Alpha.RandomPrinciples ∧ Readable ∧ splittingNumber = ℵ₁)) := by
  obtain ⟨M, N, hs, hd, hl, hc, hb, hn, hsp, hr⟩ := extensions_read
  have h₁ := witnesses (N := N)
    (OldIn.of_extension hs (hs (powersetIn_mem omega_mem)) (hs omegaFunsIn_mem) hd hl) hc hb hn
  have h₂ : N.Witnesses Readable :=
    of_sentence ReadableIn.hasSentence ReadableIn.univ_iff (ReadableIn.of_extension hs hd hr)
  have h₃ : N.Witnesses (splittingNumber = ℵ₁) :=
    of_sentence (R := SplittingNumberEqAleph1In)
      ⟨_, isSentence_splittingNumberEqAleph1Sentence,
        fun _ _ ↦ satisfies_splittingNumberEqAleph1Sentence_iff⟩
      splittingNumberEqAleph1In_univ_iff hsp
  exact (h₁.and (h₂.and h₃)).consistent

assert_standard_axioms consistent_read

end TopologyByExample.Forcing.OldReals
