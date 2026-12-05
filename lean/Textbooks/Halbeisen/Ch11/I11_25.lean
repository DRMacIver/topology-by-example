/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.25: a common Rudin–Keisler upper bound for two free ultrafilters, avoiding P- and Q-points

Item 11.25 gives, for two free ultrafilters on `ω`, a third one lying above both in the Rudin–Keisler
order which fails both the P-point and the Q-point condition. The Lean
statement takes two free ultrafilters `U` and `V` on `ω` (`IsFreeUltrafilter`, the glossary reading of
"ultrafilter `⊆ [ω]^ω`") and asserts the existence of a free ultrafilter `W` with `¬ IsPPointUltrafilter W`,
`¬ IsQPointUltrafilter W`, `RudinKeislerLE U W` and `RudinKeislerLE V W`. The P-point and Q-point notions are
the glossary's ultrafilter notions, which already include freeness; the freeness of `W` is stated explicitly
for clarity. The proof is not formalized here.

The statement uses no Cited, Related Result or Unproved proposition and no named object from an earlier item,
so no earlier item file is imported. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.25. Given two free ultrafilters `U` and `V` on `ω`, there exist a free ultrafilter `W` on `ω`
that is not a P-point and not a Q-point, with `U` and `V` both Rudin–Keisler reducible to `W`. -/
theorem exists_free_ultrafilter_above_of_neither_p_nor_q_point (U V : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) (hV : IsFreeUltrafilter V) :
    ∃ W : Ultrafilter ℕ, IsFreeUltrafilter W ∧ ¬ IsPPointUltrafilter W ∧ ¬ IsQPointUltrafilter W ∧
      RudinKeislerLE U W ∧ RudinKeislerLE V W := by
  sorry

end Halbeisen
