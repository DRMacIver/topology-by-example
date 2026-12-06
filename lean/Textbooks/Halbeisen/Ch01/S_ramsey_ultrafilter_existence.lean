/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ramsey_ultrafilter_existence: Ramsey ultrafilters under the Continuum Hypothesis

This item states that Ramsey ultrafilters exist under the Continuum Hypothesis. The Lean statement assumes
`Halbeisen.CH` (the form `ℵ₁ = 𝔠`) and concludes that some ultrafilter on `ℕ` is a Ramsey ultrafilter in the
general sense of Chapter 1, `Halbeisen.IsRamseyUltrafilterGeneral`: it is free, and for every number `n` and every
finite colouring of the `n`-element subsets of `ℕ` some member of the ultrafilter is homogeneous. The
Chapter 11 notion, which uses two colours of pairs, is related to it by the glossary bridge
`Halbeisen.isRamseyUltrafilter_of_general`; the item sits in Chapter 1 and so uses the general notion.

The second clause of the item, that the axioms of Set Theory alone do not prove the existence of Ramsey
ultrafilters, is a statement about provability (an independence result), so it is not formalized here.

The proof is not formalized here (proofs follow in a later stage). The item only points to the proof that
Chapter 11 gives for the Continuum Hypothesis, so it is not a separate claim and nothing else is stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.ramsey_ultrafilter_existence. If the Continuum Hypothesis holds, then there is an
ultrafilter on `ℕ` which is a Ramsey ultrafilter in the general sense of Chapter 1. -/
theorem ramsey_ultrafilter_exists_under_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilterGeneral U := by
  sorry

end Halbeisen
