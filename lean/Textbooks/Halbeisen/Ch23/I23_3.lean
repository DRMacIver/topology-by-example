/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.3: Ramsey ultrafilters are Halpern–Läuchli ultrafilters

The item says that every Ramsey ultrafilter is a Halpern–Läuchli ultrafilter. Both notions are glossary
definitions of this chapter: `IsRamseyUltrafilter` (Chapter 11) and `IsHLUltrafilter` (Chapter 23, the
ultrafilters on `[ω]^ω` that, for every perfect tree and every two-colouring of its finite sequences, admit a
perfect subtree and a set in the ultrafilter on whose levels the colouring is constant). The statement is
rendered on `Ultrafilter ℕ`, as the glossary does.

The proof colours the pairs of levels by a property of the tree. A homogeneous set for that colouring
gives a uniform splitting pattern on its levels. Two cases are distinguished by whether every node of the
tree has a set of levels, on which it splits into two colour-`0` extensions, that lies in the ultrafilter.
In the first case the colour-`0` splittings are used directly. In the second case a node with no such set
forces, on a set in the ultrafilter, at least three extensions at each level, at most one of which has
colour `0`; so the splittings are built from colour-`1` nodes. In both cases a perfect subtree is built
level by level from the homogeneous levels, and every node of the subtree on those levels has the same
colour.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Free ultrafilters -/

/-- A set whose complement is finite belongs to a free ultrafilter. -/
private lemma free_mem_of_compl_finite {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ U :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2 s hs

/-- Every member of a free ultrafilter is infinite. -/
private lemma free_infinite {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s ∈ U) : s.Infinite :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).1 s hs

/-- The increasing enumeration of an infinite member of a free ultrafilter stays in the set. -/
private lemma incEnum_mem {x : Set ℕ} (hx : x.Infinite) (k : ℕ) : incEnum x k ∈ x := by
  have h := Set.mem_range_self (f := incEnum x) k
  rwa [range_incEnum hx] at h

/-! ### Prefixes in trees -/

/-- If `s` is a prefix of `u` of length `m`, then `u` restricted to `m` is `s`. -/
private lemma take_eq_of_prefix {s u : List (Fin 2)} {m : ℕ} (hs : s <+: u) (hl : s.length = m) :
    u.take m = s := by
  have h := List.prefix_iff_eq_take.1 hs
  rw [hl] at h
  exact h.symm

/-- A prefix of a member of a tree is a member of the tree. -/
private lemma prefix_mem_of_isTree {T : Set (List (Fin 2))} (hT : IsTree T) {s u : List (Fin 2)}
    (hu : u ∈ T) (hs : s <+: u) : s ∈ T := by
  rcases hs.length_le.eq_or_lt with h | h
  · rw [hs.eq_of_length h]
    exact hu
  · rw [← take_eq_of_prefix hs rfl]
    exact hT u hu _ h

/-- In a perfect tree every member has a proper extension in the tree that has an extension of
every given length. -/
private lemma exists_ext_length {T : Set (List (Fin 2))} (hPerf : IsPerfectTree T) {u : List (Fin 2)}
    (hu : u ∈ T) (L : ℕ) : ∃ v ∈ T, u <+: v ∧ L ≤ v.length := by
  have step : ∀ v ∈ T, ∃ w ∈ T, v <+: w ∧ v.length < w.length := by
    intro v hv
    obtain ⟨n, hn, t₀, ht₀, _, _, hl₀, _, _, h₀, _⟩ := hPerf v hv
    exact ⟨t₀, ht₀, List.prefix_iff_eq_take.2 h₀.symm, by omega⟩
  induction L with
  | zero => exact ⟨u, hu, List.prefix_refl u, Nat.zero_le _⟩
  | succ L ih =>
    obtain ⟨v, hv, huv, hLv⟩ := ih
    obtain ⟨w, hw, hvw, hlt⟩ := step v hv
    exact ⟨w, hw, huv.trans hvw, by omega⟩

/-- In a perfect tree every member extends to a member of every greater length. -/
private lemma exists_ext_exact {T : Set (List (Fin 2))} (hTree : IsTree T) (hPerf : IsPerfectTree T)
    {u : List (Fin 2)} (hu : u ∈ T) {L : ℕ} (hL : u.length ≤ L) :
    ∃ v ∈ T, v.length = L ∧ u <+: v := by
  obtain ⟨v, hv, huv, hLv⟩ := exists_ext_length hPerf hu L
  refine ⟨v.take L, prefix_mem_of_isTree hTree hv (List.take_prefix L v), ?_, ?_⟩
  · rw [List.length_take]
    exact min_eq_left hLv
  · rw [List.prefix_iff_eq_take] at huv ⊢
    rw [List.take_take, min_eq_left hL]
    exact huv

/-! ### Three extensions and their splittings -/

/-- The node `s` has three pairwise distinct extensions of length `m` in `T`. -/
private abbrev ThreeAbove (T : Set (List (Fin 2))) (s : List (Fin 2)) (m : ℕ) : Prop :=
  ∃ u v w : List (Fin 2), u ∈ T ∧ v ∈ T ∧ w ∈ T ∧ u.length = m ∧ v.length = m ∧ w.length = m ∧
    s <+: u ∧ s <+: v ∧ s <+: w ∧ u ≠ v ∧ u ≠ w ∧ v ≠ w

/-- Three distinct extensions of length `m` extend to three distinct extensions of length `m + 1`. -/
private lemma threeAbove_succ {T : Set (List (Fin 2))} (hTree : IsTree T) (hPerf : IsPerfectTree T)
    {s : List (Fin 2)} {m : ℕ} (h : ThreeAbove T s m) : ThreeAbove T s (m + 1) := by
  obtain ⟨u, v, w, hu, hv, hw, hlu, hlv, hlw, hsu, hsv, hsw, huv, huw, hvw⟩ := h
  obtain ⟨u', hu', hlu', huu'⟩ := exists_ext_exact hTree hPerf hu (L := m + 1) (by omega)
  obtain ⟨v', hv', hlv', hvv'⟩ := exists_ext_exact hTree hPerf hv (L := m + 1) (by omega)
  obtain ⟨w', hw', hlw', hww'⟩ := exists_ext_exact hTree hPerf hw (L := m + 1) (by omega)
  have key : ∀ a b a' b' : List (Fin 2), a <+: a' → b <+: b' → a.length = m → b.length = m →
      a' = b' → a = b := by
    intro a b a' b' ha hb hla hlb heq
    rw [← take_eq_of_prefix ha hla, ← take_eq_of_prefix hb hlb, heq]
  refine ⟨u', v', w', hu', hv', hw', hlu', hlv', hlw', hsu.trans huu', hsv.trans hvv',
    hsw.trans hww', ?_, ?_, ?_⟩
  · intro e
    exact huv (key u v u' v' huu' hvv' hlu hlv e)
  · intro e
    exact huw (key u w u' w' huu' hww' hlu hlw e)
  · intro e
    exact hvw (key v w v' w' hvv' hww' hlv hlw e)

/-- Three distinct extensions of length `m` give three distinct extensions of every length `m' ≥ m`. -/
private lemma threeAbove_mono {T : Set (List (Fin 2))} (hTree : IsTree T) (hPerf : IsPerfectTree T)
    {s : List (Fin 2)} {m m' : ℕ} (hmm : m ≤ m') (h : ThreeAbove T s m) : ThreeAbove T s m' := by
  induction m', hmm using Nat.le_induction with
  | base => exact h
  | succ k _ ih => exact threeAbove_succ hTree hPerf ih

/-- In a perfect tree every node has three distinct extensions of some length. -/
private lemma threeAbove_eventually {T : Set (List (Fin 2))} (hTree : IsTree T)
    (hPerf : IsPerfectTree T) {s : List (Fin 2)} (hs : s ∈ T) : ∃ m, ThreeAbove T s m := by
  obtain ⟨n, hn, t₀, ht₀, t₁, ht₁, hl₀, hl₁, hne, h₀, h₁⟩ := hPerf s hs
  obtain ⟨n', hn', u₀, hu₀, u₁, hu₁, hl₀', hl₁', hne', h₀', h₁'⟩ := hPerf t₀ ht₀
  obtain ⟨v, hv, hlv, htv⟩ := exists_ext_exact hTree hPerf ht₁ (L := n') (by omega)
  have hst₀ : s <+: t₀ := List.prefix_iff_eq_take.2 h₀.symm
  have hst₁ : s <+: t₁ := List.prefix_iff_eq_take.2 h₁.symm
  have ht₀u₀ : t₀ <+: u₀ := List.prefix_iff_eq_take.2 h₀'.symm
  have ht₀u₁ : t₀ <+: u₁ := List.prefix_iff_eq_take.2 h₁'.symm
  have e₀ : u₀.take t₀.length = t₀ := h₀'
  have hsv : s <+: v := hst₁.trans htv
  have hu₀v : u₀ ≠ v := by
    intro e
    apply hne
    have e1 := take_eq_of_prefix ht₀u₀ hl₀
    have e2 := take_eq_of_prefix htv hl₁
    rw [← e1, ← e2, e]
  have hu₁v : u₁ ≠ v := by
    intro e
    apply hne
    have e1 := take_eq_of_prefix ht₀u₁ hl₀
    have e2 := take_eq_of_prefix htv hl₁
    rw [← e1, ← e2, e]
  exact ⟨n', u₀, u₁, v, hu₀, hu₁, hv, hl₀', hl₁', hlv, hst₀.trans ht₀u₀, hst₀.trans ht₀u₁, hsv,
    hne', hu₀v, hu₁v⟩

/-- A three-fold family of extensions of `t` gives extensions of `s` when `s` is a prefix of `t`. -/
private lemma threeAbove_of_prefix {T : Set (List (Fin 2))} {s t : List (Fin 2)} {m : ℕ}
    (hst : s <+: t) (h : ThreeAbove T t m) : ThreeAbove T s m := by
  obtain ⟨u, v, w, hu, hv, hw, hlu, hlv, hlw, htu, htv, htw, huv, huw, hvw⟩ := h
  exact ⟨u, v, w, hu, hv, hw, hlu, hlv, hlw, hst.trans htu, hst.trans htv, hst.trans htw, huv, huw,
    hvw⟩

/-- The levels at which the node `s` has two distinct extensions in `T` that both take the value `0`. -/
private def splitSet (T : Set (List (Fin 2))) (f : List (Fin 2) → Fin 2) (s : List (Fin 2)) :
    Set ℕ :=
  {l | ∃ u v : List (Fin 2), u ∈ T ∧ v ∈ T ∧ u.length = l ∧ v.length = l ∧ s <+: u ∧ s <+: v ∧
    u ≠ v ∧ f u = 0 ∧ f v = 0}

/-- Membership in `splitSet`, unfolded. -/
private lemma mem_splitSet {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {s : List (Fin 2)}
    {l : ℕ} : l ∈ splitSet T f s ↔ ∃ u v : List (Fin 2), u ∈ T ∧ v ∈ T ∧ u.length = l ∧
      v.length = l ∧ s <+: u ∧ s <+: v ∧ u ≠ v ∧ f u = 0 ∧ f v = 0 :=
  Iff.rfl

/-- If the level `m` is not a splitting level of `s0`, then among three extensions of `s0`
at level `m` (as in `ThreeAbove`) two distinct ones take the value `1`; they extend any `s`
with `s0 ⊆ s`. -/
private lemma two_ones_of_three {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2}
    {s0 : List (Fin 2)} {m : ℕ} (hm : m ∉ splitSet T f s0) {s : List (Fin 2)} (hs : s0 <+: s)
    (h : ThreeAbove T s m) :
    ∃ a b : List (Fin 2), a ∈ T ∧ b ∈ T ∧ a.length = m ∧ b.length = m ∧ s <+: a ∧ s <+: b ∧
      a ≠ b ∧ f a = 1 ∧ f b = 1 := by
  obtain ⟨u, v, w, hu, hv, hw, hlu, hlv, hlw, hsu, hsv, hsw, huv, huw, hvw⟩ := h
  have key : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
  have zero_pair : ∀ a b : List (Fin 2), a ∈ T → b ∈ T → a.length = m → b.length = m →
      s <+: a → s <+: b → a ≠ b → f a = 0 → f b = 0 → False := by
    intro a b ha hb hla hlb hsa hsb hab fa fb
    exact hm (mem_splitSet.2 ⟨a, b, ha, hb, hla, hlb, hs.trans hsa, hs.trans hsb, hab, fa, fb⟩)
  rcases key (f u) with fu | fu <;> rcases key (f v) with fv | fv <;>
    rcases key (f w) with fw | fw
  all_goals first
    | exact ⟨u, v, hu, hv, hlu, hlv, hsu, hsv, huv, fu, fv⟩
    | exact ⟨u, w, hu, hw, hlu, hlw, hsu, hsw, huw, fu, fw⟩
    | exact ⟨v, w, hv, hw, hlv, hlw, hsv, hsw, hvw, fv, fw⟩
    | exact (zero_pair u v hu hv hlu hlv hsu hsv huv fu fv).elim
    | exact (zero_pair u w hu hw hlu hlw hsu hsw huw fu fw).elim
    | exact (zero_pair v w hv hw hlv hlw hsv hsw hvw fv fw).elim

/-! ### Homogeneous levels -/

/-- The two-element sets `{n, m}` with `n < m` are coloured by whether the property fails. -/
private lemma pair_colour_iff (P : ℕ → ℕ → Prop) {n m : ℕ} (h : n < m) :
    (∃ a ∈ ({n, m} : Finset ℕ), ∃ b ∈ ({n, m} : Finset ℕ), a < b ∧ ¬ P a b) ↔ ¬ P n m := by
  constructor
  · rintro ⟨a, ha, b, hb, hab, hP⟩ hPnm
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> first | omega | exact hP hPnm
  · intro hP
    exact ⟨n, by simp, m, by simp, h, hP⟩

/-- Ramsey's property for pairs, applied to a property of pairs of levels which holds on a set in the
ultrafilter for each lower level: there is a set in the ultrafilter on which the property holds for
all of its pairs. -/
private lemma ramsey_pair {U : Ultrafilter ℕ} (hU : IsRamseyUltrafilter U) (P : ℕ → ℕ → Prop)
    (hP : ∀ n, ∃ A ∈ U, ∀ m ∈ A, n < m → P n m) :
    ∃ H ∈ U, ∀ n ∈ H, ∀ m ∈ H, n < m → P n m := by
  classical
  obtain ⟨hfree, hram⟩ := hU
  obtain ⟨H, hHU, hH⟩ := hram (fun p => if (∃ a ∈ p, ∃ b ∈ p, a < b ∧ ¬ P a b) then 1 else 0)
  obtain ⟨c, hc⟩ := hH
  have hcol : ∀ n ∈ H, ∀ m ∈ H, n < m →
      (if (∃ a ∈ ({n, m} : Finset ℕ), ∃ b ∈ ({n, m} : Finset ℕ), a < b ∧ ¬ P a b) then
        (1 : Fin 2) else 0) = c := by
    intro n hn m hm hnm
    have hmem : ({n, m} : Finset ℕ) ∈ finSubsets H 2 := by
      simp only [finSubsets, Set.mem_ofPred_eq]
      refine ⟨?_, Finset.card_pair hnm.ne⟩
      simp [Set.insert_subset_iff, hn, hm]
    exact hc _ hmem
  have hc0 : c = 0 := by
    obtain ⟨n, hn⟩ := (free_infinite hfree hHU).nonempty
    obtain ⟨A, hAU, hA⟩ := hP n
    obtain ⟨m, ⟨hmH, hmA⟩, hnm⟩ :=
      (free_infinite hfree (Filter.inter_mem hHU hAU)).exists_gt n
    have hPnm : P n m := hA m hmA hnm
    have hnot : ¬ (∃ a ∈ ({n, m} : Finset ℕ), ∃ b ∈ ({n, m} : Finset ℕ), a < b ∧ ¬ P a b) :=
      fun hx => (pair_colour_iff P hnm).1 hx hPnm
    have h1 := hcol n hn m hmH hnm
    rw [ite_eq_right_of_eq_false _ _ (eq_false hnot)] at h1
    exact h1.symm
  refine ⟨H, hHU, fun n hn m hm hnm => ?_⟩
  by_contra hnot
  have h1 := hcol n hn m hm hnm
  rw [ite_eq_left_of_eq_true _ _ (eq_true ((pair_colour_iff P hnm).2 hnot)), hc0] at h1
  exact absurd h1 (by decide)

/-! ### Perfect trees built from levels -/

/-- The nodes of the tree built from `b0` by extending through the levels `h 1, h 2, …`, each node of
level `h (k + 1)` extending a node of level `h k`, with colour `c` and satisfying `R`. -/
private def levelNodes (T : Set (List (Fin 2))) (f : List (Fin 2) → Fin 2) (c : Fin 2)
    (R : List (Fin 2) → Prop) (h : ℕ → ℕ) (b0 : List (Fin 2)) : ℕ → Set (List (Fin 2))
  | 0 => {b0}
  | k + 1 => {u | u ∈ T ∧ u.length = h (k + 1) ∧ f u = c ∧ R u ∧
      ∃ v ∈ levelNodes T f c R h b0 k, v <+: u}

/-- Membership in the level `0` of `levelNodes`. -/
private lemma mem_levelNodes_zero {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {c : Fin 2}
    {R : List (Fin 2) → Prop} {h : ℕ → ℕ} {b0 v : List (Fin 2)} :
    v ∈ levelNodes T f c R h b0 0 ↔ v = b0 :=
  Set.mem_singleton_iff

/-- Membership in a successor level of `levelNodes`, unfolded. -/
private lemma mem_levelNodes_succ {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {c : Fin 2}
    {R : List (Fin 2) → Prop} {h : ℕ → ℕ} {b0 v : List (Fin 2)} {k : ℕ} :
    v ∈ levelNodes T f c R h b0 (k + 1) ↔ (v ∈ T ∧ v.length = h (k + 1) ∧ f v = c ∧ R v ∧
      ∃ w ∈ levelNodes T f c R h b0 k, w <+: v) :=
  Iff.rfl

/-- Every node of `levelNodes` at level `k` lies in `T`, has length `h k`, has colour `c` and satisfies `R`. -/
private lemma levelNodes_spec {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {c : Fin 2}
    {R : List (Fin 2) → Prop} {h : ℕ → ℕ} {b0 : List (Fin 2)}
    (hb : b0 ∈ T ∧ b0.length = h 0 ∧ f b0 = c ∧ R b0) (k : ℕ) :
    ∀ v ∈ levelNodes T f c R h b0 k, v ∈ T ∧ v.length = h k ∧ f v = c ∧ R v := by
  intro v hv
  cases k with
  | zero =>
    rw [mem_levelNodes_zero] at hv
    subst hv
    exact hb
  | succ k =>
    obtain ⟨a, b, d, e, _⟩ := mem_levelNodes_succ.1 hv
    exact ⟨a, b, d, e⟩

/-- Every prefix of a node of `levelNodes` at a level `k ≤ j` lies in the `k`-th level. -/
private lemma levelNodes_take {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {c : Fin 2}
    {R : List (Fin 2) → Prop} {h : ℕ → ℕ} (hh : StrictMono h) {b0 : List (Fin 2)}
    (hb : b0 ∈ T ∧ b0.length = h 0 ∧ f b0 = c ∧ R b0) (j : ℕ) :
    ∀ u ∈ levelNodes T f c R h b0 j, ∀ k ≤ j, u.take (h k) ∈ levelNodes T f c R h b0 k := by
  induction j with
  | zero =>
    intro u hu k hk
    have hk0 : k = 0 := by omega
    subst hk0
    rw [mem_levelNodes_zero] at hu
    subst hu
    rw [List.take_of_length_le hb.2.1.le, mem_levelNodes_zero]
  | succ j ih =>
    intro u hu k hk
    obtain ⟨_, hlu, _, _, v, hv, hvu⟩ := mem_levelNodes_succ.1 hu
    obtain ⟨_, hlv, _, _⟩ := levelNodes_spec hb j v hv
    rcases Nat.lt_or_ge j k with hjk | hkj
    · have hk' : k = j + 1 := by omega
      subst hk'
      rw [List.take_of_length_le hlu.le]
      exact hu
    · have hkv : h k ≤ v.length := by
        rw [hlv]
        exact hh.monotone hkj
      have e : u.take (h k) = v.take (h k) := by
        conv_rhs => rw [List.prefix_iff_eq_take.1 hvu]
        rw [List.take_take, min_eq_left hkv]
      rw [e]
      exact ih v hv k hkj

/-- The tree of all nodes lying below some node of `levelNodes`. -/
private def treeOfNodes (T : Set (List (Fin 2))) (f : List (Fin 2) → Fin 2) (c : Fin 2)
    (R : List (Fin 2) → Prop) (h : ℕ → ℕ) (b0 : List (Fin 2)) : Set (List (Fin 2)) :=
  {s | ∃ k : ℕ, ∃ u ∈ levelNodes T f c R h b0 k, s <+: u}

/-- Membership in `treeOfNodes`, unfolded. -/
private lemma mem_treeOfNodes {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2} {c : Fin 2}
    {R : List (Fin 2) → Prop} {h : ℕ → ℕ} {b0 s : List (Fin 2)} :
    s ∈ treeOfNodes T f c R h b0 ↔ ∃ k : ℕ, ∃ u ∈ levelNodes T f c R h b0 k, s <+: u :=
  Iff.rfl

/-- A tree with prescribed colour on the levels `h k`: if every node of the constructed levels
splits into two distinct nodes of the next level with the same colour, then there is a perfect subtree
all of whose nodes at the levels `h k` have colour `c`. -/
private lemma tree_of_splitting {T : Set (List (Fin 2))} (hT : IsSacksCondition T)
    {f : List (Fin 2) → Fin 2} {c : Fin 2} {R : List (Fin 2) → Prop}
    (hR : ∀ v u : List (Fin 2), v <+: u → R v → R u) {h : ℕ → ℕ} (hh : StrictMono h)
    {b0 : List (Fin 2)} (hb : b0 ∈ T ∧ b0.length = h 0 ∧ f b0 = c ∧ R b0)
    (hsplit : ∀ k : ℕ, ∀ v ∈ T, v.length = h k → f v = c → R v →
      ∃ u w : List (Fin 2), u ∈ T ∧ w ∈ T ∧ u.length = h (k + 1) ∧ w.length = h (k + 1) ∧
        v <+: u ∧ v <+: w ∧ u ≠ w ∧ f u = c ∧ f w = c) :
    ∃ T' : Set (List (Fin 2)), T' ⊆ T ∧ IsSacksCondition T' ∧
      ∀ s ∈ T', ∀ k : ℕ, s.length = h k → f s = c := by
  obtain ⟨hTree, hPerf, _⟩ := (isSacksCondition_iff T).1 hT
  refine ⟨treeOfNodes T f c R h b0, ?_, ?_, ?_⟩
  · intro s hs
    obtain ⟨k, u, hu, hsu⟩ := mem_treeOfNodes.1 hs
    exact prefix_mem_of_isTree hTree (levelNodes_spec hb k u hu).1 hsu
  · rw [isSacksCondition_iff]
    refine ⟨?_, ?_, ?_⟩
    · unfold IsTree
      intro s hs j _
      obtain ⟨k, u, hu, hsu⟩ := mem_treeOfNodes.1 hs
      exact mem_treeOfNodes.2 ⟨k, u, hu, (List.take_prefix j s).trans hsu⟩
    · unfold IsPerfectTree
      intro s hs
      obtain ⟨k, u, hu, hsu⟩ := mem_treeOfNodes.1 hs
      obtain ⟨hTu, hlu, hfu, hRu⟩ := levelNodes_spec hb k u hu
      obtain ⟨w₀, w₁, hw₀, hw₁, hl₀, hl₁, huw₀, huw₁, hne, hf₀, hf₁⟩ :=
        hsplit k u hTu hlu hfu hRu
      have hmem : ∀ w : List (Fin 2), w ∈ T → w.length = h (k + 1) → f w = c → u <+: w →
          w ∈ levelNodes T f c R h b0 (k + 1) := by
        intro w hw hl hf huw
        exact mem_levelNodes_succ.2 ⟨hw, hl, hf, hR u w huw hRu, u, hu, huw⟩
      have hlt : s.length < h (k + 1) := by
        have h1 : s.length ≤ u.length := hsu.length_le
        have h3 : h k < h (k + 1) := hh (Nat.lt_succ_self k)
        omega
      refine ⟨h (k + 1), hlt, w₀,
        mem_treeOfNodes.2 ⟨k + 1, w₀, hmem w₀ hw₀ hl₀ hf₀ huw₀, List.prefix_refl w₀⟩, w₁,
        mem_treeOfNodes.2 ⟨k + 1, w₁, hmem w₁ hw₁ hl₁ hf₁ huw₁, List.prefix_refl w₁⟩,
        hl₀, hl₁, hne, ?_, ?_⟩
      · exact take_eq_of_prefix (hsu.trans huw₀) rfl
      · exact take_eq_of_prefix (hsu.trans huw₁) rfl
    · exact ⟨b0, mem_treeOfNodes.2 ⟨0, b0, mem_levelNodes_zero.2 rfl, List.prefix_refl b0⟩⟩
  · intro s hs k hk
    obtain ⟨k', u, hu, hsu⟩ := mem_treeOfNodes.1 hs
    obtain ⟨_, hlu, _, _⟩ := levelNodes_spec hb k' u hu
    have hle : h k ≤ h k' := by
      rw [← hk, ← hlu]
      exact hsu.length_le
    have hkk : k ≤ k' := hh.le_iff_le.1 hle
    have e := take_eq_of_prefix hsu hk
    rw [← e]
    exact (levelNodes_spec hb k _ (levelNodes_take hh hb k' u hu k hkk)).2.2.1

/-- Conclusion of the Halpern–Läuchli property from a perfect subtree whose nodes at the levels
enumerated by an infinite set in the ultrafilter have constant colour. -/
private lemma hl_conclusion {U : Ultrafilter ℕ} {T : Set (List (Fin 2))} {f : List (Fin 2) → Fin 2}
    {c : Fin 2} {x : Set ℕ} (hxU : x ∈ U) (hxinf : x.Infinite) {T' : Set (List (Fin 2))}
    (hsub : T' ⊆ T) (hsack : IsSacksCondition T')
    (hprop : ∀ s ∈ T', ∀ k : ℕ, s.length = incEnum x k → f s = c) :
    ∃ T' : Set (List (Fin 2)), T' ⊆ T ∧ IsSacksCondition T' ∧
      ∃ x ∈ U, ∃ c : Fin 2, ∀ s ∈ ⋃ l ∈ x, treeLevel T' l, f s = c := by
  refine ⟨T', hsub, hsack, x, hxU, c, ?_⟩
  intro s hs
  obtain ⟨l, hl, hsl⟩ := Set.mem_iUnion₂.1 hs
  obtain ⟨hs1, hs2⟩ := hsl
  rw [← range_incEnum hxinf] at hl
  obtain ⟨k, rfl⟩ := hl
  exact hprop s hs1 k hs2

/-! ### The main argument -/

/-- For a perfect tree `T` and a colouring `f` of its finite sequences, there is a perfect subtree and a
set in `U` on whose levels the colouring is constant. -/
private lemma hl_for_tree {U : Ultrafilter ℕ} (hU : IsRamseyUltrafilter U)
    {T : Set (List (Fin 2))} (hT : IsSacksCondition T) (f : List (Fin 2) → Fin 2) :
    ∃ T' : Set (List (Fin 2)), T' ⊆ T ∧ IsSacksCondition T' ∧
      ∃ x ∈ U, ∃ c : Fin 2, ∀ s ∈ ⋃ l ∈ x, treeLevel T' l, f s = c := by
  have hfree : IsFreeUltrafilter U := hU.1
  obtain ⟨hTree, hPerf, hne⟩ := (isSacksCondition_iff T).1 hT
  have hnil : ([] : List (Fin 2)) ∈ T := nil_mem_of_isSacksCondition hT
  have hlen : ∀ n : ℕ, {s : List (Fin 2) | s.length = n}.Finite := fun n =>
    List.finite_length_eq (Fin 2) n
  by_cases hall : ∀ s ∈ T, splitSet T f s ∈ U
  · -- Case 1: every node splits into two zeros on a set in the ultrafilter.
    obtain ⟨H, hHU, hH⟩ := ramsey_pair hU (fun n m => ∀ s ∈ T, s.length = n → m ∈ splitSet T f s)
      (by
        intro n
        have hfin : {s : List (Fin 2) | s ∈ T ∧ s.length = n}.Finite :=
          (hlen n).subset (fun s hs => hs.2)
        refine ⟨⋂ s ∈ {s : List (Fin 2) | s ∈ T ∧ s.length = n}, splitSet T f s, ?_, ?_⟩
        · exact (Filter.biInter_mem hfin).2 (fun s hs => hall s hs.1)
        · intro m hm _ s hs hl
          exact Set.mem_iInter₂.1 hm s ⟨hs, hl⟩)
    obtain ⟨X, hXU, hXsub⟩ : ∃ X ∈ U, ∀ m ∈ X, m ∈ H ∧ m ∈ splitSet T f [] :=
      ⟨H ∩ splitSet T f [], Filter.inter_mem hHU (hall [] hnil),
        fun m hm => ⟨hm.1, hm.2⟩⟩
    have hXinf : X.Infinite := free_infinite hfree hXU
    have hh : StrictMono (incEnum X) := strictMono_incEnum hXinf
    have hb0 := hXsub _ (incEnum_mem hXinf 0)
    obtain ⟨u, v, hu, _, hlu, _, _, _, _, fu, _⟩ := mem_splitSet.1 hb0.2
    have hsplit : ∀ k : ℕ, ∀ v ∈ T, v.length = incEnum X k → f v = 0 → True →
        ∃ u w : List (Fin 2), u ∈ T ∧ w ∈ T ∧ u.length = incEnum X (k + 1) ∧
          w.length = incEnum X (k + 1) ∧ v <+: u ∧ v <+: w ∧ u ≠ w ∧ f u = 0 ∧ f w = 0 := by
      intro k v hv hlv _ _
      have hth := hH (incEnum X k) (hXsub _ (incEnum_mem hXinf k)).1 (incEnum X (k + 1))
        (hXsub _ (incEnum_mem hXinf (k + 1))).1 (hh (Nat.lt_succ_self k)) v hv hlv
      obtain ⟨a, b, ha, hb, hla, hlb, hva, hvb, hab, fa, fb⟩ := mem_splitSet.1 hth
      exact ⟨a, b, ha, hb, hla, hlb, hva, hvb, hab, fa, fb⟩
    obtain ⟨T', hsub, hsack, hprop⟩ := tree_of_splitting hT (f := f) (c := 0)
      (R := fun _ => True) (fun _ _ _ _ => trivial) (b0 := u) hh ⟨hu, hlu, fu, trivial⟩ hsplit
    exact hl_conclusion hXU hXinf hsub hsack hprop
  · -- Case 2: some node has no splitting zeros on a set in the ultrafilter.
    obtain ⟨s0, hs0, hs0U⟩ : ∃ s0 ∈ T, splitSet T f s0 ∉ U := by
      by_contra hc
      exact hall (fun s hs => by
        by_contra h'
        exact hc ⟨s, hs, h'⟩)
    have hIci : ∀ m0 : ℕ, Set.Ici m0 ∈ U := fun m0 =>
      free_mem_of_compl_finite hfree (by rw [Set.compl_Ici]; exact Set.finite_Iio m0)
    have hthree_mem : ∀ s ∈ T, {m : ℕ | ThreeAbove T s m} ∈ U := by
      intro s hs
      obtain ⟨m0, hm0⟩ := threeAbove_eventually hTree hPerf hs
      exact Filter.mem_of_superset (hIci m0) (fun m hm => threeAbove_mono hTree hPerf hm hm0)
    obtain ⟨H, hHU, hH⟩ := ramsey_pair hU
      (fun n m => ∀ s ∈ T, s.length = n → s0 <+: s → ThreeAbove T s m)
      (by
        intro n
        have hfin : {s : List (Fin 2) | s ∈ T ∧ s.length = n ∧ s0 <+: s}.Finite :=
          (hlen n).subset (fun s hs => hs.2.1)
        refine ⟨⋂ s ∈ {s : List (Fin 2) | s ∈ T ∧ s.length = n ∧ s0 <+: s},
          {m : ℕ | ThreeAbove T s m}, ?_, ?_⟩
        · exact (Filter.biInter_mem hfin).2 (fun s hs => hthree_mem s hs.1)
        · intro m hm _ s hs hl hsl
          exact Set.mem_iInter₂.1 hm s ⟨hs, hl, hsl⟩)
    have hcompl : (splitSet T f s0)ᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hs0U
    obtain ⟨X, hXU, hXsub⟩ : ∃ X ∈ U, ∀ m ∈ X,
        m ∈ H ∧ m ∉ splitSet T f s0 ∧ ThreeAbove T s0 m :=
      ⟨H ∩ (splitSet T f s0)ᶜ ∩ {m : ℕ | ThreeAbove T s0 m},
        Filter.inter_mem (Filter.inter_mem hHU hcompl) (hthree_mem s0 hs0),
        fun m hm => ⟨hm.1.1, hm.1.2, hm.2⟩⟩
    have hXinf : X.Infinite := free_infinite hfree hXU
    have hh : StrictMono (incEnum X) := strictMono_incEnum hXinf
    have hb0 := hXsub _ (incEnum_mem hXinf 0)
    obtain ⟨a, _, ha, _, hla, _, hsa, _, _, fa, _⟩ :=
      two_ones_of_three hb0.2.1 (List.prefix_refl s0) hb0.2.2
    have hsplit : ∀ k : ℕ, ∀ v ∈ T, v.length = incEnum X k → f v = 1 → s0 <+: v →
        ∃ u w : List (Fin 2), u ∈ T ∧ w ∈ T ∧ u.length = incEnum X (k + 1) ∧
          w.length = incEnum X (k + 1) ∧ v <+: u ∧ v <+: w ∧ u ≠ w ∧ f u = 1 ∧ f w = 1 := by
      intro k v hv hlv _ hsv
      have hth := hH (incEnum X k) (hXsub _ (incEnum_mem hXinf k)).1 (incEnum X (k + 1))
        (hXsub _ (incEnum_mem hXinf (k + 1))).1 (hh (Nat.lt_succ_self k)) v hv hlv hsv
      obtain ⟨a', b', ha', hb', hla', hlb', hva, hvb, hab, fa', fb'⟩ :=
        two_ones_of_three (hXsub _ (incEnum_mem hXinf (k + 1))).2.1 hsv hth
      exact ⟨a', b', ha', hb', hla', hlb', hva, hvb, hab, fa', fb'⟩
    obtain ⟨T', hsub, hsack, hprop⟩ := tree_of_splitting hT (f := f) (c := 1)
      (R := fun v => s0 <+: v) (fun v u hvu hv => List.IsPrefix.trans hv hvu) hh
      ⟨ha, hla, fa, hsa⟩ hsplit
    exact hl_conclusion hXU hXinf hsub hsack hprop

/-- Halbeisen 23.3. Every Ramsey ultrafilter is a Halpern–Läuchli ultrafilter. -/
theorem IsRamseyUltrafilter.isHLUltrafilter {U : Ultrafilter ℕ} (hU : IsRamseyUltrafilter U) :
    IsHLUltrafilter U := by
  unfold IsHLUltrafilter
  exact ⟨hU.1, fun T hT f => hl_for_tree hU hT f⟩

end Halbeisen
