/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.0: restricted Laver forcing is σ-centred

For a free filter `F` on `ℕ`, the restricted Laver forcing `𝕃_F` (the type `LaverRestricted F`, with the
order inherited from the Laver conditions) is a countable union of centred sets. The proof shows that two
conditions with the same stem have a common extension in `𝕃_F`, because the intersection of their trees is
again a Laver tree restricted to `F`; the stems are countably many. The book's hypothesis that `F` is a free
filter is carried by `IsFreeFilter F`, which contains the condition `F ⊆ [ω]^ω`.

This item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Members of a free filter are infinite. -/
private lemma infinite_of_mem_free {F : Filter ℕ} (hF : IsFreeFilter F) {A : Set ℕ} (hA : A ∈ F) :
    A.Infinite :=
  ((isFreeFilter_iff F).mp hF).1 A hA

/-- The successor set of a strictly increasing sequence is cofinite, hence in a free filter: its
complement lies below the entries of the sequence. -/
private lemma nextSet_seqLT_mem {F : Filter ℕ} (hF : IsFreeFilter F) (t : List ℕ) (ht : t ∈ seqLT) :
    nextSet seqLT t ∈ F := by
  apply ((isFreeFilter_iff F).mp hF).2
  have hfin : ({x | x ∈ t.toFinset} : Set ℕ).Finite := t.toFinset.finite_toSet
  apply (hfin.biUnion fun x _ => Set.finite_Iic x).subset
  intro n hn
  by_contra hcon
  apply hn
  show t ++ [n] ∈ seqLT
  refine List.pairwise_append.mpr ⟨ht, List.pairwise_singleton _ _, fun a ha b hb => ?_⟩
  rw [List.mem_singleton] at hb
  subst hb
  rcases lt_or_ge a b with h | h
  · exact h
  · exact absurd (Set.mem_iUnion₂.mpr ⟨a, by simpa using ha, h⟩) hcon

/-- The sequence with empty stem and all strictly increasing sequences as nodes is a condition of
`𝕃_F`, the top condition. -/
private def topCond {F : Filter ℕ} (hF : IsFreeFilter F) : LaverRestricted F :=
  ⟨{ stem := []
     tree := seqLT
     isTree := ⟨subset_rfl, fun t ht u hu => by
       have hsub : List.Sublist u t := by
         have := List.take_sublist u.length t
         rw [hu.2] at this
         exact this
       exact ht.sublist hsub⟩
     isStem := ⟨List.Pairwise.nil, fun t _ => Or.inr ⟨by simp, by simp⟩,
       fun t ht _ => infinite_of_mem_free hF (nextSet_seqLT_mem hF t ht)⟩ },
   fun t ht _ => nextSet_seqLT_mem hF t ht⟩

/-- Two or more conditions with the same stem have a common extension in `𝕃_F`: the intersection of
their trees is a Laver tree with that stem, and its successor sets are intersections of finitely many
members of `F`. -/
private lemma exists_common_extension {F : Filter ℕ} (hF : IsFreeFilter F) (G : Finset (LaverRestricted F))
    (hne : G.Nonempty) (s : List ℕ) (hs : ∀ q ∈ G, q.1.stem = s) :
    ∃ p : LaverRestricted F, ∀ q ∈ G, q ≤ p := by
  obtain ⟨q0, hq0⟩ := hne
  have memT : ∀ t, t ∈ (⋂ q ∈ G, q.1.tree) ↔ ∀ q ∈ G, t ∈ q.1.tree := by
    intro t
    simp
  have hseqT : (⋂ q ∈ G, q.1.tree) ⊆ seqLT := fun t ht => q0.1.isTree.1 ((memT t).mp ht q0 hq0)
  have hcl : ∀ t ∈ (⋂ q ∈ G, q.1.tree), ∀ u, InitSeg u t → u ∈ (⋂ q ∈ G, q.1.tree) := fun t ht u hu =>
    (memT u).mpr fun q hq => q.1.isTree.2 t ((memT t).mp ht q hq) u hu
  have hs0 : s ∈ (⋂ q ∈ G, q.1.tree) := (memT s).mpr fun q hq => by
    have h := q.1.isStem.1
    rw [hs q hq] at h
    exact h
  have hcomp : ∀ t ∈ (⋂ q ∈ G, q.1.tree), InitSeg t s ∨ InitSeg s t := fun t ht => by
    have h := q0.1.isStem.2.1 t ((memT t).mp ht q0 hq0)
    rw [hs q0 hq0] at h
    exact h
  have hmemF : ∀ t ∈ (⋂ q ∈ G, q.1.tree), InitSeg s t → nextSet (⋂ q ∈ G, q.1.tree) t ∈ F := by
    intro t ht hst
    have hEq : nextSet (⋂ q ∈ G, q.1.tree) t = ⋂ q ∈ (G : Set (LaverRestricted F)), nextSet q.1.tree t := by
      ext n
      simp [nextSet, memT]
    rw [hEq, Filter.biInter_mem G.finite_toSet]
    intro q hq
    have hq' : q ∈ G := Finset.mem_coe.mp hq
    have hstem : InitSeg q.1.stem t := by
      rw [hs q hq']
      exact hst
    exact q.2 t ((memT t).mp ht q hq') hstem
  let C : LaverCondition :=
    { stem := s
      tree := ⋂ q ∈ G, q.1.tree
      isTree := ⟨hseqT, hcl⟩
      isStem := ⟨hs0, hcomp, fun t ht hst => infinite_of_mem_free hF (hmemF t ht hst)⟩ }
  refine ⟨⟨C, fun t ht hst => hmemF t ht hst⟩, fun q hq => ?_⟩
  refine (LaverCondition.le_iff _ _).mpr ⟨?_, fun t ht => (memT t).mp ht q hq⟩
  show InitSeg q.1.stem s
  rw [hs q hq]
  exact initSeg_refl s

/-- Halbeisen 27.0. For every free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred. -/
theorem laverRestricted_isSigmaCentred (F : Filter ℕ) (hF : IsFreeFilter F) :
    IsSigmaCentred (LaverRestricted F) := by
  refine ⟨Set.range (fun s : List ℕ => {p : LaverRestricted F | p.1.stem = s}), Set.countable_range _,
    ?_, ?_⟩
  · rintro c ⟨s, rfl⟩ G hG
    have hs : ∀ q ∈ G, q.1.stem = s := fun q hq => hG (Finset.mem_coe.mpr hq)
    rcases G.eq_empty_or_nonempty with rfl | hne
    · exact ⟨topCond hF, by simp⟩
    · exact exists_common_extension hF G hne s hs
  · exact Set.eq_univ_of_forall fun p => ⟨_, ⟨p.1.stem, rfl⟩, rfl⟩

end Halbeisen
