/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.0: restricted Laver forcing is σ-centred

For a free filter `F` on `ℕ`, the restricted Laver forcing `𝕃_F` (the type `LaverRestricted F`, with the
order inherited from the Laver conditions) is a countable union of centred sets. The proof shows that two
conditions with the same stem have a common extension in `𝕃_F`, because the intersection of their trees is
again a Laver tree restricted to `F`; the stems are countably many. The book's hypothesis that `F` is a free
filter is carried by `IsFreeFilter F`, which contains the condition `F ⊆ [ω]^ω`. Proof omitted here.

This item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.0. For every free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred. -/
theorem laverRestricted_isSigmaCentred (F : Filter ℕ) (hF : IsFreeFilter F) :
    IsSigmaCentred (LaverRestricted F) := by
  sorry

end Halbeisen
