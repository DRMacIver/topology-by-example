/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ellentuck_base_intersections: the basic family is a base closed under intersections

This item records three facts about the basic family `ℬ` of the Ellentuck topology (the glossary's
`basicFamily`, built from the basic open sets `basicOpen s x` for admissible pairs `IsBasicPair s x`). The
whole space `[ω]^ω` is the basic open set `[∅, ω]^ω`, and so lies in `ℬ`. The intersection of two basic
open sets is empty or is the basic open set of the pair `(s ∪ t, x ∩ y)`, which is again admissible. Hence a
nonempty finite intersection of members of `ℬ` is a member of `ℬ`. The book leaves the last fact as an
exercise, and it is stated here for a finite family indexed by `Fin (n + 1)`, so that the family is nonempty.

The book's standing side conditions are restored where the notation `[s, x]^ω` is used: both basic pairs
in the intersection claim are admissible, and the exhibited pair `(s ∪ t, x ∩ y)` is asserted to be
admissible, as the book's notation requires.

The book's qualifier "non-empty" is read as the hypothesis `(⋂ i, B i).Nonempty` on the intersection, and
the indexing by `Fin (n + 1)` makes the family itself nonempty; both are needed, since neither the empty set
nor the set of all subsets of `ω` lies in `ℬ`. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 10.S.ellentuck_base_intersections. The whole space `[ω]^ω` is the basic open set `[∅, ω]^ω`. -/
theorem infSubsets_univ_eq_basicOpen_empty :
    infSubsets (univ : Set ℕ) = basicOpen ∅ univ := by
  ext z
  simp [basicOpen]

/-- Halbeisen 10.S.ellentuck_base_intersections. The whole space `[ω]^ω`, written as the basic open set
`[∅, ω]^ω`, is a member of the basic family `ℬ`. -/
theorem basicOpen_empty_univ_mem_basicFamily :
    basicOpen ∅ univ ∈ basicFamily := by
  have hpair : IsBasicPair ∅ univ :=
    ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, infinite_univ⟩, by simp⟩
  exact ⟨∅, univ, hpair, rfl⟩

/-- Halbeisen 10.S.ellentuck_base_intersections. For two admissible basic pairs `(s, x)` and `(t, y)`, the
intersection of the basic open sets `[s, x]^ω` and `[t, y]^ω` is either empty or equal to the basic open set
`[s ∪ t, x ∩ y]^ω`, and the pair `(s ∪ t, x ∩ y)` is admissible in that case. Restored side conditions:
`IsBasicPair` for both given pairs and for the exhibited pair. -/
theorem basicOpen_inter_eq_empty_or_basicOpen_union {s t : Finset ℕ} {x y : Set ℕ}
    (hsx : IsBasicPair s x) (hty : IsBasicPair t y) :
    basicOpen s x ∩ basicOpen t y = ∅ ∨
      (IsBasicPair (s ∪ t) (x ∩ y) ∧ basicOpen s x ∩ basicOpen t y = basicOpen (s ∪ t) (x ∩ y)) := by
  by_cases hne : (basicOpen s x ∩ basicOpen t y).Nonempty
  · right
    obtain ⟨z, hzA, hzB⟩ := hne
    obtain ⟨hzinf, hsz, hzsx⟩ := hzA
    obtain ⟨_, htz, hzty⟩ := hzB
    have hzI : z.Infinite := ((mem_infSubsets_nat _ _).1 hzinf).2
    -- every point of a common member lies in the union of the two bases
    have hgen : ∀ w : Set ℕ, w ∈ basicOpen s x → w ∈ basicOpen t y →
        w ⊆ ((s ∪ t : Finset ℕ) : Set ℕ) ∪ (x ∩ y) := by
      intro w hwA hwB w' hw'
      obtain ⟨_, _, hwsx⟩ := hwA
      obtain ⟨_, _, hwty⟩ := hwB
      rcases hwsx hw' with h1 | h1 <;> rcases hwty hw' with h2 | h2
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 h1)))
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 h1)))
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 h2)))
      · exact Or.inr ⟨h1, h2⟩
    have hsub : z ⊆ ((s ∪ t : Finset ℕ) : Set ℕ) ∪ (x ∩ y) := hgen z ⟨hzinf, hsz, hzsx⟩ ⟨hzinf, htz, hzty⟩
    -- the common member is infinite and lies in a finite set plus `x ∩ y`, so `x ∩ y` is infinite
    have hxy : (x ∩ y).Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have hfinU : (((s ∪ t : Finset ℕ) : Set ℕ) ∪ (x ∩ y)).Finite :=
        (Finset.finite_toSet _).union hfin
      exact hzI (hfinU.subset hsub)
    have hxyI : (x ∩ y) ∈ infSubsets (univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).2 ⟨subset_univ _, hxy⟩
    have hpair : IsBasicPair (s ∪ t) (x ∩ y) := by
      refine ⟨hxyI, fun a ha b hb => ?_⟩
      rcases Finset.mem_union.1 ha with ha | ha
      · exact hsx.2 a ha b hb.1
      · exact hty.2 a ha b hb.2
    -- the common member gives the containments needed to move between the two sides
    have hts : (t : Set ℕ) ⊆ (s : Set ℕ) ∪ x := fun a ha => hzsx (htz ha)
    have hst : (s : Set ℕ) ⊆ (t : Set ℕ) ∪ y := fun a ha => hzty (hsz ha)
    refine ⟨hpair, Set.Subset.antisymm ?_ ?_⟩
    · rintro w ⟨hwA, hwB⟩
      refine ⟨hwA.1, ?_, hgen w hwA hwB⟩
      intro a ha
      rcases Finset.mem_union.1 (Finset.mem_coe.1 ha) with h | h
      · exact hwA.2.1 (Finset.mem_coe.2 h)
      · exact hwB.2.1 (Finset.mem_coe.2 h)
    · rintro w ⟨hwI, hwsub, hwsub'⟩
      refine ⟨⟨hwI, ?_, ?_⟩, ⟨hwI, ?_, ?_⟩⟩
      · intro a ha
        exact hwsub (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 ha)))
      · intro a ha
        rcases hwsub' ha with h | h
        · rcases Finset.mem_union.1 (Finset.mem_coe.1 h) with h' | h'
          · exact Or.inl (Finset.mem_coe.2 h')
          · exact hts (Finset.mem_coe.2 h')
        · exact Or.inr h.1
      · intro a ha
        exact hwsub (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 ha)))
      · intro a ha
        rcases hwsub' ha with h | h
        · rcases Finset.mem_union.1 (Finset.mem_coe.1 h) with h' | h'
          · exact hst (Finset.mem_coe.2 h')
          · exact Or.inl (Finset.mem_coe.2 h')
        · exact Or.inr h.2
  · left
    exact Set.not_nonempty_iff_eq_empty.1 hne

/-- Halbeisen 10.S.ellentuck_base_intersections. A nonempty finite intersection of members of the basic
family `ℬ` is again a member of `ℬ`. The family is indexed by `Fin (n + 1)`, so it is nonempty, and the
intersection is assumed nonempty, the book's "non-empty" (the empty set is never in `ℬ`). -/
theorem basicFamily_finite_inter_mem (n : ℕ) (B : Fin (n + 1) → Set (Set ℕ))
    (hB : ∀ i, B i ∈ basicFamily) (hne : (⋂ i, B i).Nonempty) :
    ⋂ i, B i ∈ basicFamily := by
  -- two members of the basic family with a common point meet in a member of the basic family
  have key : ∀ A C : Set (Set ℕ), A ∈ basicFamily → C ∈ basicFamily → (A ∩ C).Nonempty →
      A ∩ C ∈ basicFamily := by
    rintro A C ⟨s, x, hsx, rfl⟩ ⟨t, y, hty, rfl⟩ hne
    rcases basicOpen_inter_eq_empty_or_basicOpen_union hsx hty with h | ⟨hpair, h⟩
    · rw [h] at hne
      exact (Set.not_nonempty_empty hne).elim
    · exact ⟨s ∪ t, x ∩ y, hpair, h⟩
  have main : ∀ (m : ℕ) (C : Fin (m + 1) → Set (Set ℕ)), (∀ i, C i ∈ basicFamily) →
      (⋂ i, C i).Nonempty → ⋂ i, C i ∈ basicFamily := by
    intro m
    induction m with
    | zero =>
      intro C hC _
      have h0 : ⋂ i, C i = C 0 := by
        ext w
        simp only [Set.mem_iInter]
        exact ⟨fun h => h 0, fun h i => (Fin.fin_one_eq_zero i) ▸ h⟩
      rw [h0]
      exact hC 0
    | succ m ih =>
      intro C hC hne
      have hsplit : ⋂ i, C i = C 0 ∩ ⋂ i : Fin (m + 1), C i.succ := by
        ext w
        simp only [Set.mem_iInter, Set.mem_inter_iff]
        exact ⟨fun h => ⟨h 0, fun i => h i.succ⟩, fun h i => Fin.cases h.1 (fun j => h.2 j) i⟩
      have htne : (⋂ i : Fin (m + 1), C i.succ).Nonempty := by
        obtain ⟨w, hw⟩ := hne
        exact ⟨w, Set.mem_iInter.2 fun i => Set.mem_iInter.1 hw i.succ⟩
      have htail : ⋂ i : Fin (m + 1), C i.succ ∈ basicFamily :=
        ih (fun i => C i.succ) (fun i => hC _) htne
      rw [hsplit]
      exact key _ _ (hC 0) htail (by rw [← hsplit]; exact hne)
  exact main n B hB hne

end Halbeisen
