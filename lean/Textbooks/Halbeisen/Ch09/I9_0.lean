/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.0: the pseudo-intersection number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. Here `ω₁`
is `Cardinal.aleph 1` and `𝔭` is the glossary definition `pseudoIntersectionNumber`, the least cardinality of a
family of infinite sets with the strong finite intersection property and no pseudo-intersection. The restriction of
that family to infinite sets is built into the definition, so it needs no separate clause here. Because the glossary
proves that a witnessing family exists, the minimum is not a junk value and the inequality has its intended meaning.
No degenerate-case hypothesis is added and no hypothesis about the continuum is needed.

The item's proof shows that every countable family with the strong finite intersection property has a
pseudo-intersection; that argument belongs to the proof stage and is not stated as a separate claim. The book gives
no other claim in this item, and nothing in it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A countable family with the sfip has a pseudo-intersection. Enumerate the family as `range X`
(the empty family is handled separately, since every infinite set is then a pseudo-intersection).
Let `G m` be the first `m + 1` members of the enumeration; its intersection `T m` is infinite by the
sfip. A strictly increasing sequence `φ` with `φ m ∈ T m` exists, because each `T m` is infinite.
The range of `φ` is infinite, and for each `n` it lies in `X n` except possibly at the finitely many
values `φ m` with `m < n`. -/
private theorem hasPseudoIntersection_of_countable {F : Set (Set ℕ)} (hs : HasSFIP F) (hc : F.Countable) :
    HasPseudoIntersection F := by
  rcases F.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Set.univ, Set.infinite_univ, by simp⟩
  obtain ⟨X, hX⟩ := hc.exists_eq_range hne
  let G : ℕ → Finset (Set ℕ) := fun m => (Finset.range (m + 1)).image X
  have hG : ∀ m, (G m : Set (Set ℕ)) ⊆ F := by
    intro m x hx
    rw [Finset.mem_coe] at hx
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 hx
    rw [hX]
    exact ⟨i, rfl⟩
  have hT : ∀ m, (⋂ x ∈ G m, x).Infinite := fun m => hs (G m) (hG m)
  obtain ⟨φ, hφ, hφT⟩ := Filter.extraction_forall_of_frequently
    (P := fun m k => k ∈ ⋂ x ∈ G m, x)
    (fun m => Filter.frequently_atTop.2 fun a => by
      obtain ⟨b, hb, hab⟩ := (hT m).exists_gt a
      exact ⟨b, le_of_lt hab, hb⟩)
  refine ⟨Set.range φ, Set.infinite_range_of_injective hφ.injective, ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ : x ∈ Set.range X := by rw [← hX]; exact hx
  apply ((Set.finite_Iio n).image φ).subset
  rintro y ⟨⟨m, rfl⟩, hm⟩
  refine ⟨m, ?_, rfl⟩
  rw [Set.mem_Iio]
  by_contra hnm
  have hnm' : n ≤ m := not_lt.1 hnm
  apply hm
  have hmem : X n ∈ G m := by
    refine Finset.mem_image.2 ⟨n, ?_, rfl⟩
    rw [Finset.mem_range]
    omega
  exact Set.mem_iInter₂.1 (hφT m) (X n) (Finset.mem_coe.2 hmem)

/-- Halbeisen 9.0. The cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. -/
theorem aleph_one_le_pseudoIntersectionNumber :
    Cardinal.aleph 1 ≤ pseudoIntersectionNumber := by
  obtain ⟨F, -, hs, hn, hF⟩ := pseudoIntersectionNumber_exists_witness
  rw [← hF]
  by_contra hlt
  rw [not_le, Cardinal.lt_aleph_one_iff] at hlt
  exact hn (hasPseudoIntersection_of_countable hs (Cardinal.mk_le_aleph0_iff.1 hlt))

end Halbeisen
