/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# `Halbeisen.Ch25`

This module consolidates 3 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch25.S_superperfect_iff_splitting`: Halbeisen 25.S.superperfect_iff_splitting: superperfect trees via splitting nodes
* `Halbeisen.Ch25.S_reduced_open_dense`: Halbeisen 25.S.reduced_open_dense: the reduced Miller conditions are dense
* `Halbeisen.Ch25.S_df_open_dense`: Halbeisen 25.S.df_open_dense: the sets D_f are open dense in Miller forcing

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_superperfect_iff_splitting

/-!
## Halbeisen 25.S.superperfect_iff_splitting: superperfect trees via splitting nodes

This file states the characterisation of superperfect trees by splitting nodes from Chapter 25. A tree of
finite sequences of natural numbers is superperfect exactly when every node of the tree is an initial
segment of some splitting node of the tree. The statement is about an arbitrary tree, so the splitting
nodes `split(T)` are taken for every tree, as in the glossary; `IsSuperperfect T` is not assumed. The
glossary notions `IsSuperperfect`, `splitNodes` and the initial-segment relation `List.IsPrefix` are used
as defined there. No hypothesis is added and no condition is dropped. The chapter's other claims (the
definitions of `split_k(T)` and of Miller forcing, and the statements about `M̃` and `D_f`) are not part
of this item and are not formalized here.
-/

namespace Halbeisen

/-- Halbeisen 25.S.superperfect_iff_splitting. A tree is superperfect if and only if each of its nodes
is an initial segment of a splitting node of the tree. -/
theorem superperfect_iff_forall_exists_splitting_extension (T : Descriptive.tree ℕ) :
    IsSuperperfect T ↔ ∀ s ∈ T, ∃ t ∈ splitNodes T, List.IsPrefix s t := by
  unfold IsSuperperfect
  constructor
  · intro h s hs
    obtain ⟨t, ht, hst, hcard⟩ := h s hs
    exact ⟨t, (mem_splitNodes_iff T t).mpr ⟨ht, hcard⟩, hst⟩
  · intro h s hs
    obtain ⟨t, hts, hst⟩ := h s hs
    obtain ⟨ht, hcard⟩ := (mem_splitNodes_iff T t).mp hts
    exact ⟨t, ht, hst, hcard⟩

end Halbeisen

end S_superperfect_iff_splitting

section S_reduced_open_dense

/-!
## Halbeisen 25.S.reduced_open_dense: the reduced Miller conditions are dense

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

end S_reduced_open_dense

section S_df_open_dense

/-!
## Halbeisen 25.S.df_open_dense: the sets D_f are open dense in Miller forcing

For every function `f : ℕ → ℕ`, the set `D_f` of Miller conditions in which every splitting node `s` and
every immediate successor value `n` of `s` satisfy `f(|s|) < n` is open dense in Miller forcing. The glossary
name is `Halbeisen.millerDf f` (defined with the other named sets of Chapter 25), the Miller conditions are
the glossary type `Halbeisen.MillerForcing`, and "open dense" is the glossary predicate `Halbeisen.IsOpenDense`
(upward closed and cofinal in the forcing order). The book leaves the proof to the reader; the proof
given here is a pruning argument, described below.

The statement is for every `f`, as in the book; the phrase "in V" is not needed for this poset-level claim.
Nothing is added to the book's hypotheses. The item's deferred parts: none. The book's Miller conditions
include the empty tree; the glossary type `MillerForcing` requires the root to be a node, as the glossary
records, and that convention is used as stated.
-/

namespace Halbeisen

/-! The proof. Upward closure is monotonicity: a subtree of a condition has no more splitting nodes
than the condition, and each of its splitting nodes has no more successors. Density is a pruning
construction. Given a condition `T`, delete from it every immediate successor `n` of a splitting node `s`
of `T` with `n ≤ f(|s|)`, keeping only the nodes all of whose splitting ancestors are respected. The pruned
tree is still superperfect: a node of the pruned tree that splits in `T` keeps infinitely many successors,
and a node that does not split in `T` has a splitting extension in `T`, which we follow up to its first
splitting node. -/

/-- The pruning of a tree `T` at level `f`: the nodes `x` of `T` such that, for every `k < |x|`, if the
initial segment of length `k` splits in `T`, then the next value of `x` after it exceeds `f(k)`. -/
private def pruned_S_df_open_dense (T : Descriptive.tree ℕ) (f : ℕ → ℕ) : Descriptive.tree ℕ :=
  mkTree {x | x ∈ T ∧ ∀ k < x.length, x.take k ∈ splitNodes T → f k < x.getD k 0} (by
    intro x a h
    simp only [Set.mem_ofPred_eq] at h ⊢
    obtain ⟨hxa, hk⟩ := h
    refine ⟨Descriptive.Tree.mem_of_prefix (List.prefix_append x [a]) hxa, ?_⟩
    intro k hkx hsp
    have h := hk k (by simp only [List.length_append, List.length_singleton]; omega)
      (by rw [List.take_append_of_le_length hkx.le]; exact hsp)
    rwa [List.getD_append _ _ _ _ hkx] at h)

private lemma mem_pruned_iff (T : Descriptive.tree ℕ) (f : ℕ → ℕ) (x : List ℕ) :
    x ∈ pruned_S_df_open_dense T f ↔ x ∈ T ∧ ∀ k < x.length, x.take k ∈ splitNodes T → f k < x.getD k 0 :=
  Iff.rfl

private lemma treeSucc_mono {T T' : Descriptive.tree ℕ} (h : ∀ x, x ∈ T' → x ∈ T) (s : List ℕ) :
    treeSucc T' s ⊆ treeSucc T s := by
  rintro t ⟨ht, n, rfl⟩
  exact ⟨h _ ht, n, rfl⟩

private lemma treeNext_mono {T T' : Descriptive.tree ℕ} (h : ∀ x, x ∈ T' → x ∈ T) (s : List ℕ) :
    treeNext T' s ⊆ treeNext T s :=
  fun _ hn => h _ hn

private lemma splitNodes_mono {T T' : Descriptive.tree ℕ} (h : ∀ x, x ∈ T' → x ∈ T) :
    splitNodes T' ⊆ splitNodes T := by
  intro s hs
  rw [mem_splitNodes_iff_infinite] at hs ⊢
  exact ⟨h s hs.1, Set.Infinite.mono (treeSucc_mono h s) hs.2⟩

/-- A child of a node of the pruned tree is in the pruned tree when it respects the splitting
condition at the parent. -/
private lemma pruned_child_S_df_open_dense (T : Descriptive.tree ℕ) (f : ℕ → ℕ) (x : List ℕ) (n : ℕ)
    (hx : x ∈ pruned_S_df_open_dense T f) (hn : x ++ [n] ∈ T) (hsp : x ∈ splitNodes T → f x.length < n) :
    x ++ [n] ∈ pruned_S_df_open_dense T f := by
  rw [mem_pruned_iff] at hx ⊢
  refine ⟨hn, fun k hk hsk => ?_⟩
  rcases Nat.lt_or_ge k x.length with hkx | hkx
  · rw [List.take_append_of_le_length hkx.le] at hsk
    rw [List.getD_append _ _ _ _ hkx]
    exact hx.2 k hkx hsk
  · have hke : k = x.length := by
      simp only [List.length_append, List.length_singleton] at hk
      omega
    subst hke
    have htk : (x ++ [n]).take x.length = x := by simp
    have hgd : (x ++ [n]).getD x.length 0 = n := by simp
    rw [htk] at hsk
    rw [hgd]
    exact hsp hsk

/-- The immediate successors of a node that splits in `T` form an infinite set in the pruned tree. -/
private lemma pruned_treeSucc_infinite (T : Descriptive.tree ℕ) (f : ℕ → ℕ) (x : List ℕ)
    (hx : x ∈ pruned_S_df_open_dense T f) (hsp : x ∈ splitNodes T) : (treeSucc (pruned_S_df_open_dense T f) x).Infinite := by
  rw [mem_splitNodes_iff_infinite] at hsp
  have hnext : (treeNext T x).Infinite := Set.Infinite.of_image (fun n : ℕ => x ++ [n])
    ((treeSucc_eq_image T x) ▸ hsp.2)
  have hA : ((treeNext T x) \ Set.Iic (f x.length)).Infinite :=
    Set.Infinite.sdiff hnext (Set.finite_Iic _)
  have hsub : (fun n : ℕ => x ++ [n]) '' ((treeNext T x) \ Set.Iic (f x.length)) ⊆
      treeSucc (pruned_S_df_open_dense T f) x := by
    rintro t ⟨n, ⟨hn, hnI⟩, rfl⟩
    refine ⟨pruned_child_S_df_open_dense T f x n hx hn (fun _ => ?_), n, rfl⟩
    exact lt_of_not_ge hnI
  refine Set.Infinite.mono hsub (Set.Infinite.image ?_ hA)
  intro a _ b _ hab
  simpa using hab

/-- The pruned tree is superperfect when `T` is. -/
private lemma pruned_isSuperperfect (T : Descriptive.tree ℕ) (hT : IsSuperperfect T) (f : ℕ → ℕ) :
    IsSuperperfect (pruned_S_df_open_dense T f) := by
  classical
  rw [isSuperperfect_iff_infinite]
  intro x hx
  by_cases hsp : x ∈ splitNodes T
  · exact ⟨x, hx, List.prefix_refl x, pruned_treeSucc_infinite T f x hx hsp⟩
  · have hxT : x ∈ T := ((mem_pruned_iff T f x).1 hx).1
    obtain ⟨t, htT, hxt, htinf⟩ := (isSuperperfect_iff_infinite T).1 hT x hxT
    have htsp : t ∈ splitNodes T := (mem_splitNodes_iff_infinite T t).2 ⟨htT, htinf⟩
    have hQ : ∃ m, t.take m ∈ splitNodes T ∧ x.length ≤ m :=
      ⟨t.length, by rw [List.take_length]; exact htsp, hxt.length_le⟩
    obtain ⟨m0, hm0, hmin⟩ : ∃ m, (t.take m ∈ splitNodes T ∧ x.length ≤ m) ∧
        ∀ k < m, ¬ (t.take k ∈ splitNodes T ∧ x.length ≤ k) :=
      ⟨Nat.find hQ, Nat.find_spec hQ, fun k hk => Nat.find_min hQ hk⟩
    have hxu : x <+: t.take m0 := List.prefix_take_iff.2 ⟨hxt, hm0.2⟩
    obtain ⟨r, hr⟩ := hxu
    have huT : t.take m0 ∈ T := (hm0.1).1
    have huP : t.take m0 ∈ pruned_S_df_open_dense T f := by
      rw [mem_pruned_iff]
      refine ⟨huT, fun k hk hsk => ?_⟩
      have hk0 : k < m0 := lt_of_lt_of_le hk (List.length_take_le _ _)
      rcases Nat.lt_or_ge k x.length with hkx | hkx
      · rw [← hr] at hsk ⊢
        rw [List.take_append_of_le_length hkx.le] at hsk
        rw [List.getD_append _ _ _ _ hkx]
        exact ((mem_pruned_iff T f x).1 hx).2 k hkx hsk
      · exfalso
        rw [List.take_take, min_eq_left hk0.le] at hsk
        exact hmin k hk0 ⟨hsk, hkx⟩
    refine ⟨t.take m0, huP, ⟨r, hr⟩, ?_⟩
    exact pruned_treeSucc_infinite T f _ huP hm0.1

/-- The pruned tree of a Miller condition, as a Miller condition. -/
private def prunedCond (T : MillerForcing) (f : ℕ → ℕ) : MillerForcing :=
  ⟨pruned_S_df_open_dense T.tree f, by
    refine ⟨?_, pruned_isSuperperfect T.tree T.isSuperperfect f⟩
    exact (mem_pruned_iff T.tree f []).2 ⟨T.nil_mem, fun k hk => absurd hk (by simp)⟩⟩

private lemma prunedCond_mem_millerDf (T : MillerForcing) (f : ℕ → ℕ) :
    prunedCond T f ∈ millerDf f := by
  rw [mem_millerDf_iff]
  intro s hs n hn
  have hs' : s ∈ splitNodes (pruned_S_df_open_dense T.tree f) := hs
  have hsT : s ∈ splitNodes T.tree :=
    splitNodes_mono (fun x hx => ((mem_pruned_iff _ _ _).1 hx).1) hs'
  have hpn : s ++ [n] ∈ pruned_S_df_open_dense T.tree f := (mem_treeNext_iff _ _ _).1 hn
  have h1 : s.length < (s ++ [n]).length := by simp
  have h2 : (s ++ [n]).take s.length = s := by simp
  have h3 : (s ++ [n]).getD s.length 0 = n := by simp
  have key := ((mem_pruned_iff _ _ _).1 hpn).2 s.length h1 (by rw [h2]; exact hsT)
  rw [h3] at key
  exact key

/-- Halbeisen 25.S.df_open_dense. For every function `f : ℕ → ℕ`, the set `D_f` of Miller conditions is
open dense in Miller forcing: it is upward closed in the forcing order and every Miller condition has an
extension in it. -/
theorem millerDf_isOpenDense (f : ℕ → ℕ) : IsOpenDense (millerDf f) := by
  rw [isOpenDense_iff]
  refine ⟨?_, ?_⟩
  · intro a b hab ha
    rw [mem_millerDf_iff] at ha ⊢
    intro s hs n hn
    have hab' : ∀ x, x ∈ b.tree → x ∈ a.tree := (MillerForcing.le_iff a b).1 hab
    exact ha s (splitNodes_mono hab' hs) n (treeNext_mono hab' s hn)
  · intro a
    exact ⟨prunedCond a f, prunedCond_mem_millerDf a f, fun x hx => ((mem_pruned_iff _ _ _).1 hx).1⟩

end Halbeisen

end S_df_open_dense
