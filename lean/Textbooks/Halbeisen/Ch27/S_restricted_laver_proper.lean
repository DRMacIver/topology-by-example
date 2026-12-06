/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.S.restricted_laver_proper: restricted Laver forcing satisfies the countable chain condition

The item recalls that, for a free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred (the recalled fact
is Fact 27.0 and is not restated here), and that σ-centred forcing notions satisfy the countable chain condition
and are therefore proper. The in-scope claim is that `LaverRestricted F` satisfies the countable chain condition
(the glossary predicate `CCC`) for every free filter `F`. The freeness of `F` is the restored condition
`IsFreeFilter F`, which the glossary notion `LaverRestricted` drops. The implication from σ-centred to ccc is
the glossary result `isSigmaCentred_ccc` of Chapter 14; it is not imported by this statement file.

Not formalized: the properness of `𝕃_F` for every free filter `F` (class DEFERRED_META), and the properness of the
unrestricted poset of conditions (class DEFERRED_META). Both are statements about a model-theoretic property,
which is phrased in terms of generic objects and of countable elementary substructures, so they are left out.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.S.restricted_laver_proper. For every free filter `F`, the restricted Laver forcing `𝕃_F`
satisfies the countable chain condition. -/
theorem laverRestricted_ccc (F : Filter ℕ) (hF : IsFreeFilter F) :
    CCC (LaverRestricted F) := by
  sorry

end Halbeisen
