/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen 25.S.df_open_dense: the sets D_f are open dense in Miller forcing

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
private def pruned (T : Descriptive.tree ℕ) (f : ℕ → ℕ) : Descriptive.tree ℕ :=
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
    x ∈ pruned T f ↔ x ∈ T ∧ ∀ k < x.length, x.take k ∈ splitNodes T → f k < x.getD k 0 :=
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
private lemma pruned_child (T : Descriptive.tree ℕ) (f : ℕ → ℕ) (x : List ℕ) (n : ℕ)
    (hx : x ∈ pruned T f) (hn : x ++ [n] ∈ T) (hsp : x ∈ splitNodes T → f x.length < n) :
    x ++ [n] ∈ pruned T f := by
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
    (hx : x ∈ pruned T f) (hsp : x ∈ splitNodes T) : (treeSucc (pruned T f) x).Infinite := by
  rw [mem_splitNodes_iff_infinite] at hsp
  have hnext : (treeNext T x).Infinite := Set.Infinite.of_image (fun n : ℕ => x ++ [n])
    ((treeSucc_eq_image T x) ▸ hsp.2)
  have hA : ((treeNext T x) \ Set.Iic (f x.length)).Infinite :=
    Set.Infinite.sdiff hnext (Set.finite_Iic _)
  have hsub : (fun n : ℕ => x ++ [n]) '' ((treeNext T x) \ Set.Iic (f x.length)) ⊆
      treeSucc (pruned T f) x := by
    rintro t ⟨n, ⟨hn, hnI⟩, rfl⟩
    refine ⟨pruned_child T f x n hx hn (fun _ => ?_), n, rfl⟩
    exact lt_of_not_ge hnI
  refine Set.Infinite.mono hsub (Set.Infinite.image ?_ hA)
  intro a _ b _ hab
  simpa using hab

/-- The pruned tree is superperfect when `T` is. -/
private lemma pruned_isSuperperfect (T : Descriptive.tree ℕ) (hT : IsSuperperfect T) (f : ℕ → ℕ) :
    IsSuperperfect (pruned T f) := by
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
    have huP : t.take m0 ∈ pruned T f := by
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
  ⟨pruned T.tree f, by
    refine ⟨?_, pruned_isSuperperfect T.tree T.isSuperperfect f⟩
    exact (mem_pruned_iff T.tree f []).2 ⟨T.nil_mem, fun k hk => absurd hk (by simp)⟩⟩

private lemma prunedCond_mem_millerDf (T : MillerForcing) (f : ℕ → ℕ) :
    prunedCond T f ∈ millerDf f := by
  rw [mem_millerDf_iff]
  intro s hs n hn
  have hs' : s ∈ splitNodes (pruned T.tree f) := hs
  have hsT : s ∈ splitNodes T.tree :=
    splitNodes_mono (fun x hx => ((mem_pruned_iff _ _ _).1 hx).1) hs'
  have hpn : s ++ [n] ∈ pruned T.tree f := (mem_treeNext_iff _ _ _).1 hn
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
