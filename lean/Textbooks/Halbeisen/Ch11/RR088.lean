/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 88: rapid ultrafilters that are not P-points

This file records the single claim of the Related Result: if a rapid ultrafilter on `ω` exists, then a rapid
ultrafilter on `ω` exists which is not a P-point. A rapid ultrafilter is an ultrafilter whose filter is rapid
(`IsRapidFilter`, which includes freeness), and the P-point notion is the glossary's `IsPPointUltrafilter`. The
book's proof is not formalised here, and the claim is recorded as a Related Result rather than proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 88. If some rapid ultrafilter on `ω` exists, then there is a rapid ultrafilter
on `ω` that is not a P-point. -/
def RelatedResult.exists_rapid_ultrafilter_not_pPoint : Prop :=
  (∃ U : Ultrafilter ℕ, IsRapidFilter (U : Filter ℕ)) →
    ∃ U : Ultrafilter ℕ, IsRapidFilter (U : Filter ℕ) ∧ ¬ IsPPointUltrafilter U

end Halbeisen
