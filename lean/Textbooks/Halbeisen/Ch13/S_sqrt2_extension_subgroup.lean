/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.sqrt2_extension_subgroup: the group G and its extension G[√2] inside Ḡ

This item is the chapter's second toy example. It works inside the group Ḡ = (ℝ⁺, ·) of positive reals and
records three facts: the group G = (ℚ⁺, ·) is a subgroup of Ḡ, the set G[√2] of positive reals of the form
p or p · √2 with p ∈ ℚ⁺ is a subgroup of Ḡ, and G[√2] extends G (its domain contains the copy of G). The
glossary renders Ḡ as `PosReal`, the copy of G as the range of `PosRat.toPosReal`, and G[√2] as
`sqrtTwoExtension`. Each claim is a theorem about that named object; "is a subgroup" is the existence of a
`Subgroup PosReal` with the given carrier. No degenerate-case hypothesis or reading choice is needed.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The image of the group G = (ℚ⁺, ·) under the inclusion
into Ḡ = (ℝ⁺, ·) is a subgroup of Ḡ. -/
theorem posRat_toPosReal_range_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = Set.range PosRat.toPosReal := by
  sorry

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The set G[√2] inside Ḡ is a subgroup of Ḡ. -/
theorem sqrtTwoExtension_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = sqrtTwoExtension := by
  sorry

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The extension G[√2] contains the copy of G inside Ḡ,
so it extends G. -/
theorem range_toPosReal_subset_sqrtTwoExtension :
    Set.range PosRat.toPosReal ⊆ sqrtTwoExtension := by
  sorry

end Halbeisen
