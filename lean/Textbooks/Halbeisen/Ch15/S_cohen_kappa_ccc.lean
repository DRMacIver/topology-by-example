/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15
import Halbeisen.Ch14.I14_3

/-!
# Halbeisen 15.S.cohen_kappa_ccc: the Cohen posets satisfy the countable chain condition

The item is an unnumbered remark: for a cardinal `κ`, the Cohen poset `C_κ` satisfies the countable
chain condition, which the book obtains from its corollary on finite partial functions with countable
range (Corollary 14.3). The Lean statement is `CCC (CohenPoset κ)`, using the glossary notions
`CohenPoset` and `CCC`.

The book defines `C_κ` only for `κ > 0`, so the statement carries the hypothesis `0 < κ`. This is the
standing domain of the definition, which the glossary's `CohenPoset` drops; it is not an extra
assumption. The claim is therefore stated exactly for the posets the book defines. The proof applies
the chain condition for finite partial functions with countable codomain (Halbeisen 14.3, the Lean
`fnPoset_ccc`) with codomain `Fin 2`, which is countable. The positivity hypothesis is not needed for
this argument and is carried only to match the book's domain of definition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.cohen_kappa_ccc. For every positive cardinal `κ`, the Cohen poset `C_κ` satisfies
the countable chain condition. -/
theorem cohenPoset_ccc (κ : Cardinal.{u}) (hκ : 0 < κ) : CCC (CohenPoset κ) := by
  have _hpos := hκ
  exact fnPoset_ccc

end Halbeisen
