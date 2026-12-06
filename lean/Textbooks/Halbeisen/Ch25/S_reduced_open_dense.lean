/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen 25.S.reduced_open_dense: the reduced Miller conditions are dense

The reduced Miller conditions are the superperfect trees in which every node has either exactly one or
infinitely many immediate successors. The glossary's `Halbeisen.reducedMillerConditions` is this set,
viewed inside Miller forcing, where a stronger condition is a smaller tree.

The book calls this set open dense. Only density is stated here: the set is not upward closed in the
forcing order (the full tree is reduced, while its subtree of sequences beginning with 0 or 1 is a stronger
Miller condition whose root has exactly two immediate successors), and the book's construction of a reduced
subtree proves density only. The book's statement says "open dense"; we state "dense" (logged as an erratum).

Not formalized: the book's remark that, without loss of generality, the Miller conditions may be taken to be
the reduced ones (class DEFERRED_META). It is a claim that the two forcing notions have equivalent generic
extensions, not a claim about the set itself.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The least number `k` such that some splitting node of `T` extends `u` and lies `k` levels above `u`. -/
private noncomputable def splitDist (T : Descriptive.tree ℕ) (u : List ℕ) : ℕ :=
  sInf {k | ∃ s ∈ T, u <+: s ∧ s.length = u.length + k ∧ (treeSucc T s).Infinite}

/-- `s` realises the distance `splitDist T u`: it is a node of `T` extending `u`, a splitting node, and
lies exactly that many levels above `u`. -/
private def IsSplitWitness (T : Descriptive.tree ℕ) (u s : List ℕ) : Prop :=
  s ∈ T ∧ u <+: s ∧ s.length = u.length + splitDist T u ∧ (treeSucc T s).Infinite

open scoped Classical in
/-- A chosen witness for `splitDist T u`, or the empty list if there is none. -/
private noncomputable def splitWitness (T : Descriptive.tree ℕ) (u : List ℕ) : List ℕ :=
  if h : ∃ s, IsSplitWitness T u s then Classical.choose h else []

/-- The next value of the pruned tree at the node `u`: the entry of the chosen witness just after `u`. -/
private noncomputable def cNext (T : Descriptive.tree ℕ) (u : List ℕ) : ℕ :=
  (splitWitness T u).getD u.length 0

private lemma splitDist_le (T : Descriptive.tree ℕ) (u s : List ℕ) (k : ℕ) (hs : s ∈ T)
    (hpre : u <+: s) (hlen : s.length = u.length + k) (hinf : (treeSucc T s).Infinite) :
    splitDist T u ≤ k := by
  unfold splitDist
  exact Nat.sInf_le ⟨s, hs, hpre, hlen, hinf⟩

private lemma exists_isSplitWitness (T : Descriptive.tree ℕ) (u : List ℕ)
    (h : ∃ s, s ∈ T ∧ u <+: s ∧ (treeSucc T s).Infinite) : ∃ s, IsSplitWitness T u s := by
  obtain ⟨s0, hs0, hpre0, hinf0⟩ := h
  have hne : ({k | ∃ s ∈ T, u <+: s ∧ s.length = u.length + k ∧ (treeSucc T s).Infinite} : Set ℕ).Nonempty :=
    ⟨s0.length - u.length, s0, hs0, hpre0, by have := hpre0.length_le; omega, hinf0⟩
  obtain ⟨s, hs, hpre, hlen, hinf⟩ := Nat.sInf_mem hne
  exact ⟨s, hs, hpre, hlen, hinf⟩

private lemma splitWitness_spec (T : Descriptive.tree ℕ) (u : List ℕ) (h : ∃ s, IsSplitWitness T u s) :
    IsSplitWitness T u (splitWitness T u) := by
  unfold splitWitness
  split_ifs
  exact Classical.choose_spec h

private lemma one_le_splitDist (T : Descriptive.tree ℕ) (u : List ℕ)
    (hu : ∃ s, s ∈ T ∧ u <+: s ∧ (treeSucc T s).Infinite) (hns : ¬ (treeSucc T u).Infinite) :
    1 ≤ splitDist T u := by
  obtain ⟨s, hs, hpre, hlen, hinf⟩ := exists_isSplitWitness T u hu
  by_contra hcon
  have h0 : splitDist T u = 0 := by omega
  rw [h0, Nat.add_zero] at hlen
  have hsu : u = s := hpre.eq_of_length hlen.symm
  subst hsu
  exact hns hinf

private lemma prefix_append_getD (l w : List ℕ) (h : l <+: w) (hlt : l.length < w.length) :
    (l ++ [w.getD l.length 0]) <+: w := by
  obtain ⟨v, rfl⟩ := h
  have hv : v ≠ [] := by
    rintro rfl
    simp at hlt
  obtain ⟨a, v', rfl⟩ := List.exists_cons_of_ne_nil hv
  have hget : (l ++ a :: v').getD l.length 0 = a := by
    simp [List.getD_eq_getElem?_getD]
  rw [hget]
  exact ⟨v', by simp⟩

private lemma nonsplit_step (T : Descriptive.tree ℕ) (hT : IsSuperperfect T) (t : List ℕ) (ht : t ∈ T)
    (hns : ¬ (treeSucc T t).Infinite) :
    t ++ [cNext T t] ∈ T ∧ splitDist T (t ++ [cNext T t]) < splitDist T t := by
  have hex : ∃ s, s ∈ T ∧ t <+: s ∧ (treeSucc T s).Infinite := by
    obtain ⟨s, hs, hp, hi⟩ := (isSuperperfect_iff_infinite T).1 hT t ht
    exact ⟨s, hs, hp, hi⟩
  have hd := one_le_splitDist T t hex hns
  obtain ⟨hs, hpre, hlen, hinf⟩ := splitWitness_spec T t (exists_isSplitWitness T t hex)
  have hlt : t.length < (splitWitness T t).length := by omega
  have hpre2 := prefix_append_getD t _ hpre hlt
  have hmem : t ++ [cNext T t] ∈ T := Descriptive.Tree.mem_of_prefix hpre2 hs
  refine ⟨hmem, ?_⟩
  have := splitDist_le T (t ++ [cNext T t]) (splitWitness T t) (splitDist T t - 1) hs hpre2
    (by simp only [List.length_append, List.length_singleton]; omega) hinf
  omega

private noncomputable def reducedSet (T : Descriptive.tree ℕ) : Set (List ℕ) :=
  {u | u ∈ T ∧ ∀ i < u.length, (treeSucc T (u.take i)).Infinite ∨ u.getD i 0 = cNext T (u.take i)}

private lemma reducedSet_closed (T : Descriptive.tree ℕ) :
    ∀ (x : List ℕ) (a : ℕ), x ++ [a] ∈ reducedSet T → x ∈ reducedSet T := by
  rintro x a ⟨hT, hcond⟩
  refine ⟨Descriptive.Tree.mem_of_prefix (List.prefix_append x [a]) hT, fun i hi => ?_⟩
  have hi' : i < (x ++ [a]).length := by
    simp only [List.length_append, List.length_singleton]
    omega
  have h := hcond i hi'
  rwa [List.take_append_of_le_length hi.le, List.getD_append x [a] 0 i hi] at h

/-- The pruned tree: the nodes of `T` at which every splitting choice made along the way is the one the
construction fixes. -/
private noncomputable def reducedTree (T : Descriptive.tree ℕ) : Descriptive.tree ℕ :=
  mkTree (reducedSet T) (reducedSet_closed T)

private lemma mem_reducedTree_iff (T : Descriptive.tree ℕ) (x : List ℕ) :
    x ∈ reducedTree T ↔ x ∈ T ∧
      ∀ i < x.length, (treeSucc T (x.take i)).Infinite ∨ x.getD i 0 = cNext T (x.take i) :=
  Iff.rfl

private lemma mem_reducedTree_append (T : Descriptive.tree ℕ) (u : List ℕ) (hu : u ∈ reducedTree T)
    (a : ℕ) :
    u ++ [a] ∈ reducedTree T ↔ u ++ [a] ∈ T ∧ ((treeSucc T u).Infinite ∨ a = cNext T u) := by
  rw [mem_reducedTree_iff]
  obtain ⟨-, hu2⟩ := (mem_reducedTree_iff T u).1 hu
  have e1 : (u ++ [a]).take u.length = u := by
    rw [List.take_append_of_le_length le_rfl, List.take_length]
  have e2 : (u ++ [a]).getD u.length 0 = a := by
    simp [List.getD_eq_getElem?_getD]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    have h := h2 u.length (by simp)
    rwa [e1, e2] at h
  · rintro ⟨h1, h2⟩
    refine ⟨h1, fun i hi => ?_⟩
    simp only [List.length_append, List.length_singleton] at hi
    rcases Nat.lt_or_ge i u.length with hlt | hge
    · rw [List.take_append_of_le_length hlt.le, List.getD_append u [a] 0 i hlt]
      exact hu2 i hlt
    · have hi' : i = u.length := by omega
      subst hi'
      rw [e1, e2]
      exact h2

private lemma treeSucc_reducedTree_of_split (T : Descriptive.tree ℕ) (t : List ℕ) (ht : t ∈ reducedTree T)
    (hinf : (treeSucc T t).Infinite) :
    treeSucc (reducedTree T) t = treeSucc T t := by
  ext x
  rw [mem_treeSucc_iff, mem_treeSucc_iff]
  constructor
  · rintro ⟨hx, n, rfl⟩
    exact ⟨((mem_reducedTree_iff T _).1 hx).1, n, rfl⟩
  · rintro ⟨hx, n, rfl⟩
    exact ⟨(mem_reducedTree_append T t ht n).2 ⟨hx, Or.inl hinf⟩, n, rfl⟩

private lemma treeSucc_reducedTree_of_nonsplit (T : Descriptive.tree ℕ) (hT : IsSuperperfect T)
    (t : List ℕ) (ht : t ∈ reducedTree T) (hns : ¬ (treeSucc T t).Infinite) :
    treeSucc (reducedTree T) t = {t ++ [cNext T t]} := by
  have hmem : t ++ [cNext T t] ∈ reducedTree T :=
    (mem_reducedTree_append T t ht _).2
      ⟨(nonsplit_step T hT t ((mem_reducedTree_iff T t).1 ht).1 hns).1, Or.inr rfl⟩
  ext x
  rw [mem_treeSucc_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hx, n, rfl⟩
    rcases ((mem_reducedTree_append T t ht n).1 hx).2 with h | h
    · exact absurd h hns
    · rw [h]
  · rintro rfl
    exact ⟨hmem, cNext T t, rfl⟩

private lemma reducedTree_cond (T : Descriptive.tree ℕ) (hT : IsSuperperfect T) :
    ∀ t ∈ reducedTree T, Cardinal.mk ↥(treeSucc (reducedTree T) t) = 1 ∨
      Cardinal.mk ↥(treeSucc (reducedTree T) t) = Cardinal.aleph0 := by
  intro t ht
  by_cases hinf : (treeSucc T t).Infinite
  · right
    rw [treeSucc_reducedTree_of_split T t ht hinf]
    exact (mk_treeSucc_eq_aleph0_iff T t).2 hinf
  · left
    rw [treeSucc_reducedTree_of_nonsplit T hT t ht hinf, Cardinal.mk_singleton]

private lemma reducedTree_isSuperperfect (T : Descriptive.tree ℕ) (hT : IsSuperperfect T) :
    IsSuperperfect (reducedTree T) := by
  rw [isSuperperfect_iff_infinite]
  have key : ∀ n : ℕ, ∀ t : List ℕ, splitDist T t = n → t ∈ reducedTree T →
      ∃ s ∈ reducedTree T, t <+: s ∧ (treeSucc (reducedTree T) s).Infinite := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro t hd ht
      by_cases hinf : (treeSucc T t).Infinite
      · exact ⟨t, ht, List.prefix_refl t, by rw [treeSucc_reducedTree_of_split T t ht hinf]; exact hinf⟩
      · obtain ⟨hmem1, hmem2⟩ := nonsplit_step T hT t ((mem_reducedTree_iff T t).1 ht).1 hinf
        have hmemS : t ++ [cNext T t] ∈ reducedTree T :=
          (mem_reducedTree_append T t ht _).2 ⟨hmem1, Or.inr rfl⟩
        obtain ⟨s, hs, hp, hi⟩ :=
          ih (splitDist T (t ++ [cNext T t])) (by omega) (t ++ [cNext T t]) rfl hmemS
        exact ⟨s, hs, (List.prefix_append t _).trans hp, hi⟩
  intro t ht
  exact key _ t rfl ht

/-- Halbeisen 25.S.reduced_open_dense. Every Miller condition is extended, in the forcing order, by a reduced
Miller condition: each superperfect tree contains a reduced superperfect subtree. -/
theorem reducedMillerConditions_isCofinal : IsCofinal reducedMillerConditions := by
  unfold IsCofinal
  intro T
  have hnilR : [] ∈ reducedTree T.tree :=
    (mem_reducedTree_iff T.tree []).2 ⟨T.nil_mem, fun i hi => by simp at hi⟩
  let R : MillerForcing := ⟨reducedTree T.tree, hnilR, reducedTree_isSuperperfect T.tree T.isSuperperfect⟩
  refine ⟨R, ?_, ?_⟩
  · rw [mem_reducedMillerConditions_iff]
    exact reducedTree_cond T.tree T.isSuperperfect
  · exact (MillerForcing.le_iff _ _).2 fun x hx => ((mem_reducedTree_iff T.tree x).1 hx).1

end Halbeisen
