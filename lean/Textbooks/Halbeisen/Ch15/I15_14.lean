/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.14: the ultrafilter forcing is σ-closed

The item states that the ultrafilter forcing `U` is σ-closed, in the sense of the glossary notion
`Halbeisen.IsSigmaClosed`: every increasing ω-sequence of conditions has an upper bound. The conditions
of `U` are the infinite subsets of ω, ordered by almost inclusion in reverse. That `U` is a forcing
notion is a separate item (`Halbeisen.ultrafilterForcing_isForcingNotion`, from where `U` is
introduced); here the book only refers to it by that description, so it is not restated.

The book's proof is a diagonal construction modelled on its proof that the cardinal `𝔭` is
uncountable. It is not formalized here: the proof stage supplies it.

Nothing in this item is deferred; the item has a single claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 15.14. The ultrafilter forcing `U` is σ-closed: every increasing sequence of
conditions of `U` has an upper bound in `U`. -/
theorem ultrafilterForcing_isSigmaClosed : IsSigmaClosed UltrafilterForcing := by
  sorry

end Halbeisen
