/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen, Related Result 164: HL-ultrafilters and Sacks forcing

This file states the claims of the Related Result that concern the Halpern–Läuchli ultrafilters
(`IsHLUltrafilter`) as glossary notions, and proves none of them. The Related Result recalls that Ramsey
ultrafilters are HL-ultrafilters; that is Lemma 23.3 (`IsRamseyUltrafilter.isHLUltrafilter`) and is not
restated here. Its own claims about ultrafilters on `ω` are that every P-point is an HL-ultrafilter, and that
not every ultrafilter is an HL-ultrafilter. Both are stated with the glossary's notions for free ultrafilters,
following the chapter's convention that an ultrafilter on `[ω]^ω` is a free ultrafilter.

Two further claims of the Related Result concern preservation by Sacks forcing in a forcing extension, namely that
HL-ultrafilters are preserved by Sacks forcing and that they are exactly the ultrafilters so preserved. These are
statements about forcing extensions and are not stated in Lean (a deferred part of the item). The P-point and
non-HL claims are cited from Yiparaki's work, and the Related Result gives no proof of them.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 164. Every P-point is a Halpern–Läuchli ultrafilter. -/
def RelatedResult.ppoint_ultrafilter_is_hl : Prop :=
  ∀ U : Ultrafilter ℕ, IsPPointUltrafilter U → IsHLUltrafilter U

/-- Halbeisen, Related Result 164. Not every free ultrafilter is a Halpern–Läuchli ultrafilter. The
ultrafilters are restricted to free ones, following the chapter's convention for ultrafilters on `[ω]^ω`; without
this restriction the claim would hold trivially, since principal ultrafilters are not free. -/
def RelatedResult.not_every_free_ultrafilter_is_hl : Prop :=
  ¬ ∀ U : Ultrafilter ℕ, IsFreeUltrafilter U → IsHLUltrafilter U

end Halbeisen
