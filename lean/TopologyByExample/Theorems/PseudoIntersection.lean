/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# Pseudo-intersections of short decreasing sequences

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A strictly almost decreasing sequence of infinite sets of length less than `𝔱` has an infinite
pseudo-intersection. -/
theorem exists_pseudoIntersection_Iio (a : towerLength.ToType) {T : Iio a → Set ℕ}
    (hinf : ∀ b, (T b).Infinite) (hle : ∀ b c, b ≤ c → T c ⊆* T b)
    (hlt : ∀ b c, b < c → (T b \ T c).Infinite) :
    ∃ Y : Set ℕ, Y.Infinite ∧ ∀ b, Y ⊆* T b := by
  by_contra! hn
  exact (TowerUltrafilter.card_Iio_lt a).not_ge (towerNumber_le_mk (T := T)
    { infinite := hinf
      almostSubset_of_le := hle
      infinite_sdiff_of_lt := hlt
      exists_not_almostSubset := hn })

end TopologyByExample
