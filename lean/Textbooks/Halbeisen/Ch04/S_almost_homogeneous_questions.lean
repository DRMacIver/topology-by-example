/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 4.S.almost_homogeneous_questions: almost homogeneous sets for countably many 2-colourings

The remark opens with two questions about how many 2-colourings of the 2-element subsets of `ω` are needed
to destroy all almost homogeneous infinite sets, and the dual question about families of infinite sets. The
one claim of the item with formal content is the one the remark cites from Proposition 4.7: for any countable
family of 2-colourings of the 2-element subsets of `ω`, some infinite set is almost homogeneous for every
colouring in the family. Here a countable family is indexed by a type `ι` with `Countable ι`, which covers
finite and countably infinite families alike. The colourings are total functions `Finset ℕ → Fin 2`, as the
glossary convention requires, and `IsAlmostHomogeneous` is the glossary notion. This is the instance of
Proposition 4.7 with every `r_k` and `n_k` equal to `2`; it is stated directly here, and it is not derived
from the formalization of Proposition 4.7.

Not formalized: the claim that the axioms of Set Theory do not decide how large the number asked for in the
first question is, and the corresponding claim for the dual question, are both deferred as meta-mathematical
(class DEFERRED_META, cf. Chapter 18). The two questions themselves are open questions rather than claims
(class NO_FORMAL_CONTENT), so no statement is made for them. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A chosen infinite subset of `S` that is homogeneous for `c k` (Ramsey's theorem, Halbeisen 4.0).
Its value is arbitrary when no such subset exists. -/
private noncomputable def hbHom (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) (S : Set ℕ) : Set ℕ :=
  Classical.epsilon fun H : Set ℕ => H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (c k) 2 H

private theorem hbHom_spec (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) (S : Set ℕ) (hS : S.Infinite) :
    hbHom c k S ⊆ S ∧ (hbHom c k S).Infinite ∧ IsHomogeneous (c k) 2 (hbHom c k S) := by
  have key : ∃ H : Set ℕ, H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (c k) 2 H := by
    have hS' : S ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat Set.univ S).2 ⟨Set.subset_univ S, hS⟩
    obtain ⟨H, hH, hhom⟩ := exists_infSubset_homogeneous 2 2 two_pos S hS' (c k)
    obtain ⟨hHS, hHinf⟩ := (mem_infSubsets_nat S H).1 hH
    exact ⟨H, hHS, hHinf, hhom⟩
  exact Classical.epsilon_spec key

/-- The diagonal construction of the book: `hbSeq c (k+1)` is homogeneous for `c (k+1)` inside
`hbSeq c k` with its least element removed. -/
private noncomputable def hbSeq (c : ℕ → Finset ℕ → Fin 2) : ℕ → Set ℕ
  | 0 => hbHom c 0 Set.univ
  | k + 1 => hbHom c (k + 1) (hbSeq c k \ {sInf (hbSeq c k)})

private theorem hbSeq_spec (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    (hbSeq c k).Infinite ∧ IsHomogeneous (c k) 2 (hbSeq c k) := by
  induction k with
  | zero =>
    obtain ⟨-, h1, h2⟩ := hbHom_spec c 0 Set.univ Set.infinite_univ
    exact ⟨h1, h2⟩
  | succ k ih =>
    have hS : (hbSeq c k \ {sInf (hbSeq c k)}).Infinite :=
      ih.1.sdiff (Set.finite_singleton (sInf (hbSeq c k)))
    obtain ⟨-, h1, h2⟩ := hbHom_spec c (k + 1) _ hS
    exact ⟨h1, h2⟩

private theorem hbSeq_succ_sub (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    hbSeq c (k + 1) ⊆ hbSeq c k \ {sInf (hbSeq c k)} :=
  (hbHom_spec c (k + 1) (hbSeq c k \ {sInf (hbSeq c k)})
    ((hbSeq_spec c k).1.sdiff (Set.finite_singleton (sInf (hbSeq c k))))).1

private theorem hbSeq_anti (c : ℕ → Finset ℕ → Fin 2) : Antitone (hbSeq c) :=
  antitone_nat_of_succ_le fun k => (hbSeq_succ_sub c k).trans Set.sdiff_subset

private theorem hbSeq_min_mem (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    sInf (hbSeq c k) ∈ hbSeq c k :=
  Nat.sInf_mem (hbSeq_spec c k).1.nonempty

private theorem hbSeq_min_strict (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    sInf (hbSeq c k) < sInf (hbSeq c (k + 1)) := by
  have hmem : sInf (hbSeq c (k + 1)) ∈ hbSeq c (k + 1) := hbSeq_min_mem c (k + 1)
  obtain ⟨h1, h2⟩ := hbSeq_succ_sub c k hmem
  exact lt_of_le_of_ne (Nat.sInf_le h1) (fun h => h2 (Set.mem_singleton_iff.2 h.symm))

private theorem finSubsets_mono_nat {A B : Set ℕ} (hAB : A ⊆ B) {n : ℕ} {x : Finset ℕ}
    (hx : x ∈ finSubsets A n) : x ∈ finSubsets B n :=
  ⟨fun _ ha => hAB (hx.1 ha), hx.2⟩

/-- The countable-sequence core: a single infinite set almost homogeneous for every `c k`. -/
private theorem hbSeq_almost (c : ℕ → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (c k) 2 H := by
  have hmono : StrictMono (fun k => sInf (hbSeq c k)) :=
    strictMono_nat_of_lt_succ (hbSeq_min_strict c)
  refine ⟨Set.range (fun k => sInf (hbSeq c k)), Set.infinite_range_of_injective hmono.injective,
    fun k => ?_⟩
  have hsub : Set.range (fun j => sInf (hbSeq c j)) \
      ↑((Finset.range k).image (fun j => sInf (hbSeq c j))) ⊆ hbSeq c k := by
    rintro y ⟨⟨j, rfl⟩, hy⟩
    by_cases hjk : k ≤ j
    · have hh : hbSeq c j ⊆ hbSeq c k := hbSeq_anti c hjk
      exact hh (hbSeq_min_mem c j)
    · exact absurd (Finset.mem_coe.2 (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩))
        hy
  obtain ⟨c0, hc0⟩ := (hbSeq_spec c k).2
  exact ⟨Set.infinite_range_of_injective hmono.injective,
    ↑((Finset.range k).image (fun j => sInf (hbSeq c j))), Finset.finite_toSet _,
    ⟨c0, fun x hx => hc0 x (finSubsets_mono_nat hsub hx)⟩⟩

/-- Halbeisen 4.S.almost_homogeneous_questions. For any countable family of 2-colourings of the
2-element subsets of `ω`, there is an infinite `H ⊆ ω` that is almost homogeneous for every colouring in
the family simultaneously. -/
theorem countable_family_common_almost_homogeneous (ι : Type) [Countable ι]
    (π : ι → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ i, IsAlmostHomogeneous (π i) 2 H := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨Set.univ, Set.infinite_univ, fun i => isEmptyElim i⟩
  · obtain ⟨f, hf⟩ := exists_surjective_nat ι
    obtain ⟨H, hH, hall⟩ := hbSeq_almost (fun k => π (f k))
    refine ⟨H, hH, fun i => ?_⟩
    obtain ⟨k, rfl⟩ := hf i
    exact hall k

end Halbeisen
