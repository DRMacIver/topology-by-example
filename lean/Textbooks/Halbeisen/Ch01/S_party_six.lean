/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.party_six: the party problem needs at least six guests

The unnumbered claim in the setting of Chapter 1 that the guest list of a party must have at least six
members for the following to be forced: some three guests mutually shook hands on an earlier occasion, or
some three mutually did not. A party of `m` guests is
modelled by `Finset (Fin m)`, and a handshake pattern by a total two-colouring of the pairs of guests (colour
`1` for having shaken hands, colour `0` for not), so that "three mutually" means a three-element set whose pairs
all receive one colour, which is `IsHomogeneous π 2` (Chapter 4's notion, with the infiniteness clause
irrelevant for a finite set). The statement says that no party of fewer than six guests has the property.

The book's remark on the companion question, a five-person version whose exact threshold is unknown and
conjectured to be 43 guests, is an open problem; it is not formalized here (deferred part of class
`NO_FORMAL_CONTENT`).

Proof: for `m < 6` the colouring that gives colour `1` to a pair of guests exactly when their numbers differ by
`1` modulo `5` has no monochromatic triple. Its colour classes are the edges and the non-edges of a five-cycle,
and a triangle in a five-cycle is impossible, while three pairwise non-adjacent vertices of a five-cycle do not
exist.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The handshake colouring used for the lower bound: a pair of guests has colour `1` exactly when their
numbers differ by `1` modulo `5`, in either order, and colour `0` otherwise. -/
private def pentColour {m : ℕ} (s : Finset (Fin m)) : Fin 2 :=
  if ∃ x ∈ s, ∃ y ∈ s, (x.val + 1) % 5 = y.val % 5 then 1 else 0

private lemma pair_mem_finSubsets {m : ℕ} (H : Finset (Fin m)) {x y : Fin m} (hx : x ∈ H) (hy : y ∈ H)
    (hxy : x ≠ y) : ({x, y} : Finset (Fin m)) ∈ finSubsets (H : Set (Fin m)) 2 := by
  rw [mem_finSubsets_coe]
  simp [Finset.mem_powersetCard, Finset.insert_subset_iff, Finset.card_pair hxy, hx, hy]

/-- No three guests (with fewer than six guests in total) are monochromatic for `pentColour`. -/
private lemma pentColour_no_mono {m : ℕ} (hm : m < 6) (H : Finset (Fin m)) (hH : H.card = 3) :
    ¬ IsHomogeneous pentColour 2 (H : Set (Fin m)) := by
  rintro ⟨c, hc⟩
  obtain ⟨a, b, d, hab, had, hbd, rfl⟩ := Finset.card_eq_three.mp hH
  have h1 := hc _ (pair_mem_finSubsets _ (by simp) (by simp) hab)
  have h2 := hc _ (pair_mem_finSubsets _ (by simp) (by simp) had)
  have h3 := hc _ (pair_mem_finSubsets _ (by simp) (by simp) hbd)
  have ha : a.val < 5 := by have := a.isLt; omega
  have hb : b.val < 5 := by have := b.isLt; omega
  have hd : d.val < 5 := by have := d.isLt; omega
  have hab' : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have had' : a.val ≠ d.val := fun h => had (Fin.ext h)
  have hbd' : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  unfold pentColour at h1 h2 h3
  simp only [Finset.mem_insert, Finset.mem_singleton, or_and_right, exists_or, exists_eq_left] at h1 h2 h3
  split_ifs at h1 h2 h3 <;> simp_all <;> omega

/-- Halbeisen 1.S.party_six. For every party of fewer than six guests there is a two-colouring of the pairs of
guests with no three guests whose pairs all share one colour; so at least six guests must be invited. -/
theorem party_size_at_least_six :
    ∀ m : ℕ, m < 6 → ¬ ∀ π : Finset (Fin m) → Fin 2,
      ∃ H : Finset (Fin m), H.card = 3 ∧ IsHomogeneous π 2 (H : Set (Fin m)) := by
  intro m hm h
  obtain ⟨H, hH, hhom⟩ := h pentColour
  exact pentColour_no_mono hm H hH hhom

end Halbeisen
