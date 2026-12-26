/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.SetNotation
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.List
import Mathlib.Order.Bounds.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith

/-!
# Splitting trees of finite binary sequences

A splitting tree is a set of finite binary sequences which contains the empty sequence and all
initial parts of its members, and in which above each member every sufficiently large level has a
node with both successors. We prove the step of a fusion of such trees for a requirement which is
dense in a family of splitting trees and passes to smaller members of the family. The smaller tree
has the same nodes up to a given level, and above each of these nodes the same levels are served. It
has finitely many nodes such that its cones there satisfy the requirement, and each splitting
subtree contains one of these nodes. So the finitely many pieces of the tree are determined by the
tree and by nodes. If the requirement does not pass to smaller trees, then it is still met by
finitely many members of the family below the smaller tree.

To achieve this, take a level `N` such that each node up to the given level has two extensions of
length `N`. Treat the nodes of length `N` one after the other. Above one of them only the levels in
one interval lose their splitting nodes, and the intervals for different nodes are disjoint. So
above one of the two extensions the level is still served.

* `Serves`, `IsSplitting`: the trees.
* `Family`: the closure properties of the family of trees.
* `Family.exists_front`, `Family.exists_step`: the step of the fusion.
* `fusion_limit`: the limit of a fusion keeps nodes and bounds.
* `IsSplitting.of_fusion`: the limit of a fusion is a splitting tree.
* `IsSplitting.exists_ne`: no two late values of a branch are tied.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SplittingTrees

/-- Above the node `s` the set `T` has a node of length `k` with both successors. -/
@[expose] def Serves (T : Set (List Bool)) (s : List Bool) (k : ℕ) : Prop :=
  ∃ t, s <+: t ∧ t.length = k ∧ ∀ b, t ++ [b] ∈ T

/-- A tree of finite binary sequences such that above each node every sufficiently large level has a
node with both successors. -/
structure IsSplitting (T : Set (List Bool)) : Prop where
  nil_mem : [] ∈ T
  down : ∀ t ∈ T, ∀ s, s <+: t → s ∈ T
  serves : ∀ s ∈ T, ∃ K, ∀ k ≥ K, Serves T s k

/-- The nodes of `T` which are comparable with `w`. -/
@[expose] def cone (T : Set (List Bool)) (w : List Bool) : Set (List Bool) :=
  {t ∈ T | t <+: w ∨ w <+: t}

/-- The set `T` with the part above `w` replaced by the set `S`. -/
@[expose] def replace (T : Set (List Bool)) (w : List Bool) (S : Set (List Bool)) :
    Set (List Bool) :=
  {t ∈ T | ¬ w <+: t} ∪ S

variable {T S A : Set (List Bool)} {s t u w : List Bool} {k n K : ℕ}

theorem Serves.mono (h : Serves T s k) (hu : u <+: s) : Serves T u k :=
  let ⟨t, h1, h2⟩ := h; ⟨t, hu.trans h1, h2⟩

theorem Serves.le (h : Serves T s k) : s.length ≤ k :=
  let ⟨_, h1, h2, _⟩ := h; h2 ▸ h1.length_le

/-- Serving a node depends only on the nodes above it which are one step longer. -/
theorem Serves.congr (h : Serves T s k) (hS : ∀ t ∈ T, s <+: t → t.length = k + 1 → t ∈ S) :
    Serves S s k := by
  obtain ⟨t, h1, h2, h3⟩ := h
  exact ⟨t, h1, h2, fun b ↦ hS _ (h3 b) (h1.trans (List.prefix_append _ _)) (by simp [h2])⟩

/-- **The limit of a fusion** keeps the nodes and the bounds of all trees of the sequence. -/
theorem fusion_limit {q : ℕ → Set (List Bool)} (hsub : ∀ n, q (n + 1) ⊆ q n)
    (hagree : ∀ n, ∀ t ∈ q n, t.length ≤ n → t ∈ q (n + 1))
    (hserve : ∀ n s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (q n) s k) →
      ∀ k ≥ K, Serves (q (n + 1)) s k) (n : ℕ) :
    (∀ t ∈ q n, t.length ≤ n → t ∈ ⋂ n, q n) ∧
      ∀ s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (q n) s k) → ∀ k ≥ K, Serves (⋂ n, q n) s k := by
  have hanti : Antitone q := antitone_nat_of_succ_le hsub
  have hall {n : ℕ} {t : List Bool} (ht : t ∈ q n) (hn : t.length ≤ n) : t ∈ ⋂ n, q n := by
    refine mem_iInter.mpr fun m ↦ ?_
    rcases le_total m n with h | h
    · exact hanti h ht
    · induction m, h using Nat.le_induction with
      | base => exact ht
      | succ m h ih => exact hagree m t ih (hn.trans h)
  refine ⟨fun t ↦ hall, fun s hs K hK k hk ↦ ?_⟩
  have h1 (m : ℕ) (hm : n ≤ m) : ∀ k ≥ K, Serves (q m) s k := by
    induction m, hm using Nat.le_induction with
    | base => exact hK
    | succ m hm ih => exact hserve m s (hs.trans hm) K ih
  exact (h1 (max n (k + 1)) (le_max_left _ _) k hk).congr
    fun t ht _ hl ↦ hall ht (hl ▸ le_max_right _ _)

namespace IsSplitting

/-- Nodes have arbitrarily long extensions. -/
theorem exists_extension (hT : IsSplitting T) (hs : s ∈ T) (hn : s.length ≤ n) :
    ∃ t ∈ T, s <+: t ∧ t.length = n := by
  obtain ⟨K, hK⟩ := hT.serves s hs
  obtain ⟨t, h1, h2, h3⟩ := hK (max K n) (le_max_left _ _)
  have h4 := hT.down _ (h3 true) t (List.prefix_append _ _)
  refine ⟨t.take n, hT.down t h4 _ (List.take_prefix _ _), ?_, ?_⟩
  · exact List.prefix_take_iff.mpr ⟨h1, hn⟩
  · rw [List.length_take, h2]
    exact min_eq_left (le_max_right _ _)

/-- Each node has two different extensions of each sufficiently large length. -/
theorem exists_two (hT : IsSplitting T) (hs : s ∈ T) : ∃ K, ∀ n ≥ K, ∃ t ∈ T, ∃ t' ∈ T,
    s <+: t ∧ s <+: t' ∧ t.length = n ∧ t'.length = n ∧ t ≠ t' := by
  obtain ⟨K, hK⟩ := hT.serves s hs
  obtain ⟨u, h1, h2, h3⟩ := hK K le_rfl
  refine ⟨K + 1, fun n hn ↦ ?_⟩
  have hl (b : Bool) : (u ++ [b]).length ≤ n := by simp only [List.length_append, h2]; exact hn
  obtain ⟨t, ht, h4, h5⟩ := hT.exists_extension (h3 true) (hl true)
  obtain ⟨t', ht', h4', h5'⟩ := hT.exists_extension (h3 false) (hl false)
  refine ⟨t, ht, t', ht', (h1.trans (List.prefix_append _ _)).trans h4,
    (h1.trans (List.prefix_append _ _)).trans h4', h5, h5', ?_⟩
  rintro rfl
  have h6 := (List.prefix_of_prefix_length_le h4 h4' (by simp)).eq_of_length (by simp)
  simp at h6

/-- The nodes comparable with a node form a splitting tree. -/
theorem cone (hT : IsSplitting T) (hw : w ∈ T) : IsSplitting (cone T w) := by
  refine ⟨⟨hT.nil_mem, .inl List.nil_prefix⟩, fun t ht s hs ↦ ⟨hT.down t ht.1 s hs, ?_⟩,
    fun s hs ↦ ?_⟩
  · rcases ht.2 with h | h
    · exact .inl (hs.trans h)
    · exact List.prefix_or_prefix_of_prefix hs h
  · obtain ⟨u, hu, hsu, hwu⟩ : ∃ u ∈ T, s <+: u ∧ w <+: u := by
      rcases hs.2 with h | h
      exacts [⟨w, hw, h, List.prefix_rfl⟩, ⟨s, hs.1, List.prefix_rfl, h⟩]
    obtain ⟨K, hK⟩ := hT.serves u hu
    exact ⟨K, fun k hk ↦ ((hK k hk).congr (S := SplittingTrees.cone T w)
      fun t ht hut _ ↦ ⟨ht, .inr (hwu.trans hut)⟩).mono hsu⟩

/-- The result of replacing the part above a node by a splitting tree of comparable nodes is a
splitting tree. -/
theorem replace (hT : IsSplitting T) (hS : IsSplitting S)
    (h : S ⊆ SplittingTrees.cone T w) : IsSplitting (replace T w S) := by
  have hw : w ∈ S := by
    obtain ⟨t, ht, -, h1⟩ := hS.exists_extension hS.nil_mem (n := w.length) (by simp)
    rcases (h ht).2 with h2 | h2
    · exact h2.eq_of_length h1 ▸ ht
    · exact h2.eq_of_length h1.symm ▸ ht
  refine ⟨.inr hS.nil_mem, ?_, ?_⟩
  · rintro t (⟨ht, h1⟩ | ht) s hs
    · exact .inl ⟨hT.down t ht s hs, fun h2 ↦ h1 (h2.trans hs)⟩
    · exact .inr (hS.down t ht s hs)
  · have key : ∀ s ∈ S, ∃ K, ∀ k ≥ K, Serves (SplittingTrees.replace T w S) s k := fun s hs ↦ by
      obtain ⟨K, hK⟩ := hS.serves s hs
      exact ⟨K, fun k hk ↦ (hK k hk).congr fun t ht _ _ ↦ .inr ht⟩
    rintro s (⟨hs, h1⟩ | hs)
    · by_cases h2 : s <+: w
      · obtain ⟨K, hK⟩ := key w hw
        exact ⟨K, fun k hk ↦ (hK k hk).mono h2⟩
      · obtain ⟨K, hK⟩ := hT.serves s hs
        refine ⟨K, fun k hk ↦ (hK k hk).congr fun t ht hst _ ↦ .inl ⟨ht, fun h3 ↦ ?_⟩⟩
        exact (List.prefix_or_prefix_of_prefix hst h3).elim h2 h1
    · exact key s hs

/-- **No ties between late values.** For two different large numbers, some node of the tree has
different values there. -/
theorem exists_ne (hK : ∀ k ≥ K, Serves T [] k) {l l' : ℕ} (hl : K ≤ l) (hl' : K ≤ l')
    (hne : l ≠ l') : ∃ t ∈ T, ∃ b, t[l]? = some b ∧ t[l']? = some (!b) := by
  wlog h : l < l' generalizing l l'
  · obtain ⟨t, ht, b, h1, h2⟩ := this hl' hl hne.symm (by omega)
    exact ⟨t, ht, !b, h2, by simpa using h1⟩
  obtain ⟨t, -, h2, h3⟩ := hK l' hl'
  refine ⟨t ++ [!t[l]], h3 _, t[l], ?_, ?_⟩
  · rw [List.getElem?_append_left (by omega), List.getElem?_eq_getElem]
  · simp [← h2]

/-- **The limit of a fusion.** -/
theorem of_fusion {q : ℕ → Set (List Bool)} (hq : ∀ n, IsSplitting (q n))
    (hsub : ∀ n, q (n + 1) ⊆ q n) (hagree : ∀ n, ∀ t ∈ q n, t.length ≤ n → t ∈ q (n + 1))
    (hserve : ∀ n s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (q n) s k) →
      ∀ k ≥ K, Serves (q (n + 1)) s k) : IsSplitting (⋂ n, q n) := by
  refine ⟨mem_iInter.mpr fun n ↦ (hq n).nil_mem, fun t ht s hs ↦ mem_iInter.mpr fun n ↦
    (hq n).down t (mem_iInter.mp ht n) s hs, fun s hs ↦ ?_⟩
  obtain ⟨K, hK⟩ := (hq s.length).serves s (mem_iInter.mp hs _)
  exact ⟨K, (fusion_limit hsub hagree hserve s.length).2 s le_rfl K hK⟩

end IsSplitting

/-- A family of splitting trees closed under the operations used in a fusion. -/
structure Family (E : Set (Set (List Bool))) : Prop where
  splitting : ∀ T ∈ E, IsSplitting T
  cone_mem : ∀ T ∈ E, ∀ w ∈ T, cone T w ∈ E
  replace_mem : ∀ T ∈ E, ∀ w ∈ T, ∀ S ∈ E, S ⊆ cone T w → replace T w S ∈ E

variable {E D : Set (Set (List Bool))} {p q : Set (List Bool)}

/-- The set `Z` of nodes of `q` above `u` is finite. The cones of `q` at these nodes belong to `D`,
and each splitting subtree of `q` which contains `u` contains one of them. -/
private def FrontAt (D : Set (Set (List Bool))) (q : Set (List Bool)) (u : List Bool) : Prop :=
  ∃ Z ⊆ q, Z.Finite ∧ (∀ w ∈ Z, cone q w ∈ D) ∧
    ∀ r ⊆ q, IsSplitting r → u ∈ r → ∃ w ∈ Z, w ∈ r

private theorem FrontAt.mono {q' : Set (List Bool)} (hE : Family E)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D) (h : FrontAt D q u) (hq' : q' ∈ E) (hq : q' ⊆ q) :
    FrontAt D q' u := by
  obtain ⟨Z, -, hZf, h1, h2⟩ := h
  refine ⟨Z ∩ q', inter_subset_right, hZf.subset inter_subset_left, fun w hw ↦ ?_,
    fun r hr hrs hu ↦ ?_⟩
  · exact hDo _ (h1 w hw.1) _ (hE.cone_mem q' hq' w hw.2) fun t ht ↦ ⟨hq ht.1, ht.2⟩
  · obtain ⟨w, hw, hwr⟩ := h2 r (hr.trans hq) hrs hu
    exact ⟨w, ⟨hw, hr hwr⟩, hwr⟩

/-- The part of a tree above one node is replaced, such that a front of cones belongs to `D` there.
Up to the level `L` nothing changes, and from some level on the node is served. -/
private theorem exists_above (hE : Family E) (hD : ∀ T ∈ E, ∃ S ∈ E, S ∈ D ∧ S ⊆ T)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D)
    (hp : p ∈ E) (hu : u ∈ p) {L : ℕ} (hL : u.length ≤ L) :
    ∃ q ∈ E, q ⊆ p ∧ (∀ t ∈ p, u <+: t → t.length ≤ L → t ∈ q) ∧ (∀ t ∈ p, ¬ u <+: t → t ∈ q) ∧
      (∃ K, ∀ k ≥ K, Serves q u k) ∧ FrontAt D q u := by
  have key (Z : Set (List Bool)) (hZ : Z.Finite) : (∀ w ∈ Z, w ∈ p ∧ u <+: w ∧ w.length = L) →
      ∃ q ∈ E, q ⊆ p ∧ (∀ t ∈ p, (∀ w ∈ Z, w <+: t → t = w) → t ∈ q) ∧
        ∀ w ∈ Z, w ∈ q ∧ cone q w ∈ D := by
    induction Z, hZ using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨p, hp, subset_rfl, fun t ht _ ↦ ht, fun _ h ↦ h.elim⟩
    | @insert w Z hw _ ih =>
      intro h
      obtain ⟨q, hq, hqp, h1, h2⟩ := ih fun w hw ↦ h w (.inr hw)
      obtain ⟨hwp, huw, hwL⟩ := h w (.inl rfl)
      have hinc {w' t : List Bool} (hw' : w' ∈ Z) (h3 : w' <+: t) (h4 : w <+: t) : False := by
        have h5 := (List.prefix_of_prefix_length_le h3 h4
          ((h w' (.inr hw')).2.2.trans hwL.symm).le).eq_of_length
          ((h w' (.inr hw')).2.2.trans hwL.symm)
        exact hw (h5 ▸ hw')
      have hwq : w ∈ q := h1 w hwp fun w' hw' h3 ↦ (hinc hw' h3 List.prefix_rfl).elim
      obtain ⟨S, hS, hSD, hSq⟩ := hD _ (hE.cone_mem q hq w hwq)
      have hwS : w ∈ S := by
        obtain ⟨t, ht, -, h1⟩ := (hE.splitting S hS).exists_extension
          (hE.splitting S hS).nil_mem (n := w.length) (by simp)
        rcases (hSq ht).2 with h2 | h2
        · exact h2.eq_of_length h1 ▸ ht
        · exact h2.eq_of_length h1.symm ▸ ht
      have hsub : replace q w S ⊆ q := by
        rintro t (ht | ht)
        exacts [ht.1, (hSq ht).1]
      have hq' := hE.replace_mem q hq w hwq S hS hSq
      refine ⟨_, hq', hsub.trans hqp, fun t ht h3 ↦ ?_, ?_⟩
      · by_cases h4 : w <+: t
        · exact .inr (h3 w (.inl rfl) h4 ▸ hwS)
        · exact .inl ⟨h1 t ht fun w' hw' ↦ h3 w' (.inr hw'), h4⟩
      · rintro w' (rfl | hw')
        · refine ⟨.inr hwS, hDo S hSD _ (hE.cone_mem _ hq' _ (.inr hwS)) ?_⟩
          rintro t ⟨ht | ht, h3⟩
          · exact (hE.splitting S hS).down _ hwS t (h3.resolve_right ht.2)
          · exact ht
        · obtain ⟨h3, h4⟩ := h2 w' hw'
          have h5 : w' ∈ replace q w S := .inl ⟨h3, hinc hw' List.prefix_rfl⟩
          exact ⟨h5, hDo _ h4 _ (hE.cone_mem _ hq' _ h5) fun t ht ↦ ⟨hsub ht.1, ht.2⟩⟩
  obtain ⟨q, hq, hqp, h1, h2⟩ := key {w | w ∈ p ∧ u <+: w ∧ w.length = L}
    ((List.finite_length_le Bool L).subset fun w hw ↦ hw.2.2.le) fun w hw ↦ hw
  have hqs := hE.splitting q hq
  have h3 : ∀ t ∈ p, u <+: t → t.length ≤ L → t ∈ q := fun t ht _ hl ↦ h1 t ht fun w hw h3 ↦
    (h3.eq_of_length (le_antisymm h3.length_le (hl.trans hw.2.2.ge))).symm
  refine ⟨q, hq, hqp, h3, fun t ht hut ↦ h1 t ht fun w hw h4 ↦ (hut (hw.2.1.trans h4)).elim,
    hqs.serves u (h3 u hu List.prefix_rfl hL), {w | w ∈ p ∧ u <+: w ∧ w.length = L},
    fun w hw ↦ (h2 w hw).1, (List.finite_length_le Bool L).subset fun w hw ↦ hw.2.2.le,
    fun w hw ↦ (h2 w hw).2, fun r hr hrs hur ↦ ?_⟩
  obtain ⟨w, hw, huw, hwL⟩ := hrs.exists_extension hur hL
  exact ⟨w, ⟨hqp (hr hw), huw, hwL⟩, hw⟩

/-- **The step of a fusion with a front.** Let the part `D` of the family be dense and closed under
smaller members of the family. For each `n`, a member of the family has a subtree in the family with
the same nodes up to the level `n`, such that above each of these nodes the subtree serves all
levels from any bound from which the tree serves them. The cones of the subtree at finitely many
nodes belong to `D`, and each splitting subtree contains one of these nodes. -/
theorem Family.exists_front (hE : Family E) (hD : ∀ T ∈ E, ∃ S ∈ E, S ∈ D ∧ S ⊆ T)
    (hDo : ∀ S ∈ D, ∀ T ∈ E, T ⊆ S → T ∈ D) (hp : p ∈ E) (n : ℕ) : ∃ q ∈ E, q ⊆ p ∧
      (∀ t ∈ p, t.length ≤ n → t ∈ q) ∧
      (∀ s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves p s k) → ∀ k ≥ K, Serves q s k) ∧
      ∃ Z ⊆ q, Z.Finite ∧ (∀ w ∈ Z, cone q w ∈ D) ∧
        ∀ r ⊆ q, IsSplitting r → ∃ w ∈ Z, w ∈ r := by
  have hps := hE.splitting p hp
  -- a level with two extensions of each short node
  obtain ⟨N, hnN, hN⟩ : ∃ N ≥ n, ∀ s ∈ p, s.length ≤ n → ∃ t ∈ p, ∃ t' ∈ p,
      s <+: t ∧ s <+: t' ∧ t.length = N ∧ t'.length = N ∧ t ≠ t' := by
    choose! K hK using fun s (hs : s ∈ p) ↦ hps.exists_two hs
    obtain ⟨B, hB⟩ := ((List.finite_length_le Bool n).image K).bddAbove
    exact ⟨max n B, le_max_left _ _, fun s hs hsn ↦
      hK s hs _ ((hB ⟨s, hsn, rfl⟩).trans (le_max_right _ _))⟩
  let W : Set (List Bool) := {w | w ∈ p ∧ w.length = N}
  have hWf : W.Finite := (List.finite_length_le Bool N).subset fun w hw ↦ hw.2.le
  -- a level from which all nodes of that length are served
  obtain ⟨L₀, hNL, hL₀⟩ : ∃ L₀ ≥ N, ∀ w ∈ W, ∀ k ≥ L₀, Serves p w k := by
    choose! K hK using fun w (hw : w ∈ W) ↦ hps.serves w hw.1
    obtain ⟨B, hB⟩ := (hWf.image K).bddAbove
    exact ⟨max N B, le_max_left _ _, fun w hw k hk ↦
      hK w hw k (((hB ⟨w, hw, rfl⟩).trans (le_max_right _ _)).trans hk)⟩
  have hdis {w w' t : List Bool} (hw : w ∈ W) (hw' : w' ∈ W) (h1 : w <+: t) (h2 : w' <+: t) :
      w = w' := (List.prefix_of_prefix_length_le h1 h2 (hw.2.trans hw'.2.symm).le).eq_of_length
        (hw.2.trans hw'.2.symm)
  have key (Z : Set (List Bool)) (hZ : Z.Finite) : Z ⊆ W → ∃ q ∈ E, q ⊆ p ∧
      (∀ t ∈ p, t.length ≤ L₀ → t ∈ q) ∧ (∀ w ∈ W, w ∉ Z → ∀ t ∈ p, w <+: t → t ∈ q) ∧
      (∃ L ≥ L₀, ∀ w ∈ Z, ∀ k ≥ L, Serves q w k) ∧
      (∀ w ∈ W, ∀ w' ∈ W, w ≠ w' → ∀ k ≥ L₀, Serves q w k ∨ Serves q w' k) ∧
      ∀ w ∈ Z, FrontAt D q w := by
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      exact fun _ ↦ ⟨p, hp, subset_rfl, fun t ht _ ↦ ht, fun _ _ _ t ht _ ↦ ht,
        ⟨L₀, le_rfl, fun _ h ↦ h.elim⟩, fun w hw _ _ _ k hk ↦ .inl (hL₀ w hw k hk),
        fun _ h ↦ h.elim⟩
    | @insert u Z hu _ ih =>
      intro hZW
      obtain ⟨q, hq, hqp, h1, h2, ⟨L, hL, h3⟩, h4, h5⟩ :=
        ih fun w hw ↦ hZW (.inr hw)
      have huW : u ∈ W := hZW (.inl rfl)
      have huq : u ∈ q := h1 u huW.1 (huW.2.trans_le hNL)
      obtain ⟨q', hq', hqq, h6, h7, ⟨K, hK⟩, h8⟩ :=
        exists_above hE hD hDo hq huq (huW.2.trans_le (hNL.trans hL))
      -- nothing changes above the other nodes
      have h9 {w : List Bool} (hw : w ∈ W) (hwu : w ≠ u) {k : ℕ} (h : Serves q w k) :
          Serves q' w k :=
        h.congr fun t ht hwt _ ↦ h7 t ht fun hut ↦ hwu (hdis hw huW hwt hut)
      -- the node is served up to the level `L`
      have h10 {k : ℕ} (hk : L₀ ≤ k) (hkL : k < L) : Serves q' u k :=
        ((hL₀ u huW k hk).congr fun t ht hut _ ↦ h2 u huW hu t ht hut).congr
          fun t ht hut hl ↦ h6 t ht hut (by omega)
      have h11 {w : List Bool} (hw : w ∈ W) (hwu : w ≠ u) {k : ℕ} (hk : L₀ ≤ k) :
          Serves q' u k ∨ Serves q' w k := by
        by_cases hwZ : w ∈ Z
        · by_cases hkL : k < L
          · exact .inl (h10 hk hkL)
          · exact .inr (h9 hw hwu (h3 w hwZ k (not_lt.mp hkL)))
        · exact .inr (h9 hw hwu ((hL₀ w hw k hk).congr fun t ht hwt _ ↦ h2 w hw hwZ t ht hwt))
      refine ⟨q', hq', hqq.trans hqp, fun t ht hl ↦ ?_, fun w hw hwZ t ht hwt ↦ ?_,
        ⟨max L K, hL.trans (le_max_left _ _), ?_⟩, fun w hw w' hw' hne k hk ↦ ?_,
        ?_⟩
      · by_cases hut : u <+: t
        · exact h6 t (h1 t ht hl) hut (hl.trans hL)
        · exact h7 t (h1 t ht hl) hut
      · have hwu : w ≠ u := fun h ↦ hwZ (.inl h)
        exact h7 t (h2 w hw (fun h ↦ hwZ (.inr h)) t ht hwt) fun hut ↦ hwu (hdis hw huW hwt hut)
      · rintro w (rfl | hw) k hk
        · exact hK k ((le_max_right _ _).trans hk)
        · exact h9 (hZW (.inr hw)) (fun h ↦ hu (h ▸ hw)) (h3 w hw k ((le_max_left _ _).trans hk))
      · by_cases hwu : w = u
        · exact hwu ▸ h11 hw' (fun h ↦ hne (hwu.trans h.symm)) hk
        · by_cases hwu' : w' = u
          · exact hwu' ▸ (h11 hw hwu hk).symm
          · exact (h4 w hw w' hw' hne k hk).imp (h9 hw hwu) (h9 hw' hwu')
      · rintro w (rfl | hw)
        · exact h8
        · exact (h5 w hw).mono hE hDo hq' hqq
  obtain ⟨q, hq, hqp, h1, -, -, h4, h5⟩ := key W hWf subset_rfl
  refine ⟨q, hq, hqp, fun t ht hl ↦ h1 t ht (hl.trans (hnN.trans hNL)), fun s hs K hK k hk ↦ ?_,
    ?_⟩
  · by_cases hkL : k < L₀
    · exact (hK k hk).congr fun t ht _ hl ↦ h1 t ht (by omega)
    · obtain ⟨v, hsv, -, hv⟩ := hK K le_rfl
      have hsp : s ∈ p := hps.down _ (hv true) s (hsv.trans (List.prefix_append _ _))
      obtain ⟨t, ht, t', ht', h6, h7, h8, h9, h10⟩ := hN s hsp hs
      exact (h4 t ⟨ht, h8⟩ t' ⟨ht', h9⟩ h10 k (not_lt.mp hkL)).elim (·.mono h6) (·.mono h7)
  · choose! Z hZ hZf h6 h7 using h5
    refine ⟨⋃ w ∈ W, Z w, iUnion₂_subset hZ, hWf.biUnion hZf, fun w hw ↦ ?_, fun r hr hrs ↦ ?_⟩
    · obtain ⟨v, hv, hw⟩ := mem_iUnion₂.mp hw
      exact h6 v hv w hw
    · obtain ⟨w, hw, -, hwN⟩ := hrs.exists_extension hrs.nil_mem (n := N) (by simp)
      have hwW : w ∈ W := ⟨hqp (hr hw), hwN⟩
      obtain ⟨v, hv, hvr⟩ := h7 w hwW r hr hrs hw
      exact ⟨v, mem_iUnion₂.mpr ⟨w, hwW, hv⟩, hvr⟩

/-- **The step of a fusion.** Let a requirement be dense in the family. For each `n`, a member of
the family has a subtree in the family with the same nodes up to the level `n`, such that above each
of these nodes the subtree serves all levels from any bound from which the tree serves them, and the
requirement is met by finitely many members of the family below the subtree. -/
theorem Family.exists_step (hE : Family E) (hD : ∀ T ∈ E, ∃ S ∈ E, S ∈ D ∧ S ⊆ T) (hp : p ∈ E)
    (n : ℕ) : ∃ q ∈ E, q ⊆ p ∧ (∀ t ∈ p, t.length ≤ n → t ∈ q) ∧
      (∀ s, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves p s k) → ∀ k ≥ K, Serves q s k) ∧
      ∃ F ⊆ D ∩ E, F.Finite ∧ ∀ r ⊆ q, IsSplitting r → ∃ a ∈ F, ∃ w ∈ r, cone r w ⊆ a := by
  obtain ⟨q, hq, hqp, h1, h2, Z, hZ, hZf, h3, h4⟩ :=
    hE.exists_front (D := {T | ∃ S ∈ D ∩ E, T ⊆ S}) (fun T hT ↦
      let ⟨S, hS, hSD, hST⟩ := hD T hT
      ⟨S, hS, ⟨S, ⟨hSD, hS⟩, subset_rfl⟩, hST⟩)
      (fun _ ⟨S, hS, h⟩ _ _ hT ↦ ⟨S, hS, hT.trans h⟩) hp n
  choose! c hc hcs using h3
  refine ⟨q, hq, hqp, h1, h2, c '' Z, image_subset_iff.mpr hc, hZf.image c, fun r hr hrs ↦ ?_⟩
  obtain ⟨w, hw, hwr⟩ := h4 r hr hrs
  exact ⟨c w, mem_image_of_mem c hw, w, hwr, fun t ht ↦ hcs w hw ⟨hr ht.1, ht.2⟩⟩

end TopologyByExample.SplittingTrees
