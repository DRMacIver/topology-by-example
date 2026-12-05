/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch17

/-!
# Halbeisen 17.S.permutation_filter_normal: the permutation filter is a normal filter

Halbeisen 17.S.permutation_filter_normal is an unnumbered remark in the Cohen-model example of Chapter 17. It
says that the filter `𝓕` on the group `𝒢` of automorphisms of `C_ω` induced by permutations of `ω`, generated
by the subgroups `fix_𝒢(E)` for finite sets `E`, is a normal filter. The notion is the Chapter 17 one
(`Halbeisen.IsNormalFilter`, 17.D.normal_filter), which the book models on Chapter 8; Chapter 8's extra clause
about atoms has no counterpart for a group of automorphisms of a forcing notion. The Lean statement is about the
glossary object `Halbeisen.permFilter`. The book omits the proof, which is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 17.S.permutation_filter_normal. The filter `permFilter` of subgroups of the group `𝒢` of
permutation automorphisms of `C_ω` is a normal filter on `𝒢`. -/
theorem permutation_filter_isNormalFilter : IsNormalFilter permFilter := by
  sorry

end Halbeisen
