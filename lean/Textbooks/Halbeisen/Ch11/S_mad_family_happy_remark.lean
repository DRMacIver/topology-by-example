/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.mad_family_happy_remark: happy families from mad families

The item first recalls proposition 11.4: every mad family induces a happy family, namely the positive sets of
its mad filter. That recall is already stated in the file for 11.4 (`positiveSets_madFilter_isHappyFamily`) and is
not restated here. The item's own claim is that this construction yields happy families that are not Ramsey
families, and in fact not even P-families; this is what the proof of proposition 11.18 establishes. The claims are
stated with the glossary notions `madFilter`, `positiveSets`, `IsHappyFamily`, `IsRamseyFamily` and `IsPFamily`.

The mad condition on the family is kept explicitly (`IsMADFamily A`), because the glossary definition of the mad
filter is given for every family. The book's standing condition that the filter of positive sets lies in `[ω]^ω`
is not added as a hypothesis: for a mad family it is a consequence of the definitions, so the statements use the
glossary notions unchanged.

Reading choice: the remark says the happy families it produces are not Ramsey, and in fact are not even P-families.
The item's stronger claim is one coupled statement about a single mad family: its positive sets are happy, not
Ramsey and not a P-family. That coupled statement is a theorem of its own. The two separate existentials are kept
as weaker consequences. No implication between Ramsey families and P-families is assumed.

No deferred parts are formalized. No hypothesis is added beyond the book's own mad condition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not a Ramsey family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsRamseyFamily (positiveSets (madFilter A)) := by
  sorry

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is neither a Ramsey family nor a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey_and_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧
      ¬ IsRamseyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  sorry

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not even a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  sorry

end Halbeisen
