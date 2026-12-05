/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.angle_p_x_n_star: star-neighbourhoods of segmented partitions built from sets

The item records how the star of a finite segmented partition `Q_s` is formed: for a finite set `s` of
positive numbers the star adds the block consisting of `Dom(Q_s)`, and that number is the largest element of
`s`. It then describes, for an infinite set `x` of positive numbers, the star-neighbourhood `⟨P_x⟩^(n)*`
through the `n`-element subsets `s` of `x`. The statements use the glossary notions `partitionStar`,
`segmentFinitePartition`, `segmentPartition`, `segmentedStar`, `infSubsets` and `omegaDot`; the number
`Dom(Q_s)` is read as `ncard` of the domain, as the glossary does. The hypothesis `s.Nonempty` is added
where `max(s)` occurs, as the glossary entry for `Q_s` prescribes.

The book's statement puts a star on the right-hand side only: it writes `⟨P_x⟩^(n)*` as the family of the
stars `Q_s^*`. By the book's definition the members of `⟨P_x⟩^(n)*` are unstarred partitions `Q` with `n`
blocks (those whose star is coarser than `P_x`), while each `Q_s^*` has `n + 1` blocks, so read literally the
identity fails (for `n = 1` and `k ∈ x`, the star of `Q_{k}` has two blocks). We assume the intended
identity `⟨P_x⟩^(n)* = {Q_s : s ∈ [x]^n}`. The other natural reading, that the stars of the members of
`⟨P_x⟩^(n)*` are exactly the `Q_s^*`, is equivalent to it because the star is injective on these partitions;
it is stated as a second theorem, so that the book's printed right-hand side also appears.

The proofs are omitted here and will be supplied later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.angle_p_x_n_star. For every finite set `s` of positive numbers, the star of the
segmented partition `Q_s` is `Q_s` together with the block consisting of `Dom(Q_s)`. -/
theorem segmentFinitePartition_star_eq_insert_dom (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    partitionStar (segmentFinitePartition s) =
      insert {(partitionDom (segmentFinitePartition s)).ncard} (segmentFinitePartition s) := by
  sorry

/-- Halbeisen 12.S.angle_p_x_n_star. For a nonempty finite set `s` of positive numbers, the domain of
`Q_s` is the number `max(s)`. -/
theorem segmentFinitePartition_dom_card {s : Finset ℕ} (hs : (s : Set ℕ) ⊆ omegaDot) (hne : s.Nonempty) :
    (partitionDom (segmentFinitePartition s)).ncard = s.max' hne := by
  sorry

/-- Halbeisen 12.S.angle_p_x_n_star. For a nonempty finite set `s` of positive numbers, the star of `Q_s`
is `Q_s` together with the block consisting of `max(s)`. -/
theorem segmentFinitePartition_star_eq_insert_max {s : Finset ℕ} (hs : (s : Set ℕ) ⊆ omegaDot)
    (hne : s.Nonempty) :
    partitionStar (segmentFinitePartition s) = insert {s.max' hne} (segmentFinitePartition s) := by
  sorry

/-- Halbeisen 12.S.angle_p_x_n_star. For an infinite set `x` of positive numbers and every `n`, the
star-neighbourhood `⟨P_x⟩^(n)*` consists of the partitions `Q_s` for the `n`-element subsets `s` of `x`.
The book prints stars on the right-hand side; see the module docstring for the reading adopted. -/
theorem segmentedStar_segmentPartition (x : Set ℕ) (hx : x ∈ infSubsets omegaDot) (n : ℕ) :
    segmentedStar (segmentPartition x) n =
      segmentFinitePartition '' {s : Finset ℕ | (s : Set ℕ) ⊆ x ∧ s.card = n} := by
  sorry

/-- Halbeisen 12.S.angle_p_x_n_star. For an infinite set `x` of positive numbers and every `n`, the stars
of the members of `⟨P_x⟩^(n)*` are exactly the stars `Q_s^*` for the `n`-element subsets `s` of `x`. -/
theorem image_partitionStar_segmentedStar_segmentPartition (x : Set ℕ) (hx : x ∈ infSubsets omegaDot)
    (n : ℕ) :
    partitionStar '' segmentedStar (segmentPartition x) n =
      (fun s : Finset ℕ => partitionStar (segmentFinitePartition s)) ''
        {s : Finset ℕ | (s : Set ℕ) ⊆ x ∧ s.card = n} := by
  sorry

end Halbeisen
