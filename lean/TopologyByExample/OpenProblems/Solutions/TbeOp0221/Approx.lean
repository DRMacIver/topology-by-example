/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Directed
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Preorder.Finite

/-!
# Approximable tops

For a set `Y` of tops (written as coordinate pairs), a top `t` is *approximable* from `Y` if
some directed subset of `B` with least upper bound `t`, not containing `t`, has each of its
elements below a top of `Y` other than `t`. A Scott-closed set containing the tops `Y` contains
every top approximable from `Y`.

We show that finite sets can be removed from `Y`, give the three explicit shapes of an
approximation (through words, through numbers below a top `b`, through numbers below a top
`code a b s`), and show that the set of tops above any element of `B` is closed under
approximation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

/-- The top of `B` with coordinates `t`. -/
abbrev tp (t : ℕ × ℕ) : BElt := top t.1 t.2

/-- `t` is approximable from the set of tops `Y`. -/
def Approx (Y : Set (ℕ × ℕ)) (t : ℕ × ℕ) : Prop :=
  ∃ D : Set BElt, D.Nonempty ∧ DirectedOn (· ≤ ·) D ∧ IsLUB D (tp t) ∧ tp t ∉ D ∧
    ∀ d ∈ D, ∃ y ∈ Y, y ≠ t ∧ d ≤ tp y

/-- A set of tops is approximation-closed if it contains every top approximable from it. -/
def ApproxClosed (Y : Set (ℕ × ℕ)) : Prop := ∀ t, Approx Y t → t ∈ Y

/-- Approximability is monotone in the approximating set. -/
theorem Approx.mono {Y Y' : Set (ℕ × ℕ)} {t : ℕ × ℕ} (h : Approx Y t) (hY : Y ⊆ Y') :
    Approx Y' t := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  refine ⟨D, hne, hD, hlub, hnot, fun d hd ↦ ?_⟩
  obtain ⟨y, hy, hyt, hdy⟩ := hw d hd
  exact ⟨y, hY hy, hyt, hdy⟩

/-- Nothing is approximable from the empty set. -/
theorem not_approx_empty (t : ℕ × ℕ) : ¬ Approx ∅ t := by
  rintro ⟨D, ⟨d, hd⟩, -, -, -, hw⟩
  obtain ⟨y, hy, -⟩ := hw d hd
  exact hy

/-- A single top can be removed from the approximating set. -/
theorem Approx.of_insert {Y : Set (ℕ × ℕ)} {y t : ℕ × ℕ} (h : Approx (insert y Y) t) :
    Approx Y t := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  by_cases hyt : y = t
  · refine ⟨D, hne, hD, hlub, hnot, fun d hd ↦ ?_⟩
    obtain ⟨y', hy', hy't, hdy'⟩ := hw d hd
    rcases hy' with rfl | hy'
    · exact absurd hyt hy't
    · exact ⟨y', hy', hy't, hdy'⟩
  -- some element of `D` is not below `tp y`
  have : ∃ e ∈ D, ¬ e ≤ tp y := by
    by_contra hc
    push Not at hc
    have := hlub.2 hc
    obtain ⟨h1, h2⟩ := top_le_top.mp this
    exact hyt (Prod.ext h1 h2).symm
  obtain ⟨e, heD, hey⟩ := this
  refine ⟨{d ∈ D | e ≤ d}, ?_, ?_, ⟨fun d hd ↦ hlub.1 hd.1, fun u hu ↦ hlub.2 fun d hd ↦ ?_⟩,
    fun h ↦ hnot h.1, fun d hd ↦ ?_⟩
  · obtain ⟨d0, hd0⟩ := hne
    obtain ⟨f, hf, -, hef⟩ := hD _ hd0 _ heD
    exact ⟨f, hf, hef⟩
  · intro d₁ hd₁ d₂ hd₂
    obtain ⟨f, hf, h1, h2⟩ := hD _ hd₁.1 _ hd₂.1
    exact ⟨f, ⟨hf, hd₁.2.trans h1⟩, h1, h2⟩
  · obtain ⟨f, hf, h1, h2⟩ := hD _ hd _ heD
    exact h1.trans (hu ⟨hf, h2⟩)
  · obtain ⟨y', hy', hy't, hdy'⟩ := hw d hd.1
    rcases hy' with rfl | hy'
    · exact absurd (hd.2.trans hdy') hey
    · exact ⟨y', hy', hy't, hdy'⟩

/-- Finite sets can be removed from the approximating set. -/
theorem Approx.of_union_finite {Y F : Set (ℕ × ℕ)} (hF : F.Finite) {t : ℕ × ℕ}
    (h : Approx (Y ∪ F) t) : Approx Y t := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using h
  | @insert a s _ _ ih =>
    apply ih
    have : Y ∪ insert a s = insert a (Y ∪ s) := by
      ext; simp only [mem_union, mem_insert_iff]; tauto
    rw [this] at h
    exact h.of_insert

/-- Finitely many tops can be removed from an approximating set. -/
theorem Approx.of_subset_union_finite {Y Y' F : Set (ℕ × ℕ)} (hF : F.Finite) {t : ℕ × ℕ}
    (h : Approx Y t) (hY : Y ⊆ Y' ∪ F) : Approx Y' t :=
  (h.mono hY).of_union_finite hF

/-- Nothing is approximable from a finite set of tops. -/
theorem not_approx_of_finite {Y : Set (ℕ × ℕ)} (hY : Y.Finite) (t : ℕ × ℕ) : ¬ Approx Y t :=
  fun h ↦ not_approx_empty t (h.of_subset_union_finite hY (by simp))

/-- The three explicit shapes of an approximation of a top `(m, n)`. -/
theorem Approx.cases {Y : Set (ℕ × ℕ)} {m n : ℕ} (h : Approx Y (m, n)) :
    (∃ b, ∀ L, ∃ w : Word, L ≤ w.len ∧ (code m b w, n + 1) ∈ Y) ∨
      (∃ a, ∀ K, ∃ k, K ≤ k ∧ (code a m (k, []), n + 1) ∈ Y) ∨
      (∃ a b s, m = code a b s ∧ ∀ K, ∃ k, K ≤ k ∧ (code a b (s.snoc k), n) ∈ Y) := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  have hng := noGreatest_of_isLUB hlub hnot
  obtain ⟨m', n', a, b, ⟨hall, hunb⟩ | ⟨hall, hunb⟩⟩ := classify hD hne hng
  · have := eq_top_of_upperBounds_num hall hunb hlub.1
    obtain ⟨rfl, rfl⟩ := top_le_top.mp this.le
    have reach : ∀ K, ∃ k, K ≤ k ∧ ∃ y ∈ Y, NumReach m n a b k y.1 y.2 := by
      intro K
      obtain ⟨k, hk, hkD⟩ := hunb K
      obtain ⟨y, hy, hyt, hdy⟩ := hw _ hkD
      rcases hdy with ⟨h1, h2⟩ | hr
      · exact absurd (Prod.ext h1 h2) hyt
      · exact ⟨k, hk, y, hy, hr⟩
    by_cases hmb : m = b
    · subst hmb
      refine Or.inr (Or.inl ⟨a, fun K ↦ ?_⟩)
      obtain ⟨k, hk, y, hy, hr⟩ := reach K
      rcases hr with ⟨-, h2, k', hk', h3⟩ | ⟨s, hs, -⟩
      · refine ⟨k', hk.trans hk', ?_⟩
        rw [← h2, ← h3]; exact hy
      · exact absurd hs (lt_code a m s).ne
    · obtain ⟨k, -, y, hy, hr⟩ := reach 0
      rcases hr with ⟨h1, -⟩ | ⟨s, hs, -⟩
      · exact absurd h1 hmb
      refine Or.inr (Or.inr ⟨a, b, s, hs, fun K ↦ ?_⟩)
      obtain ⟨k, hk, y, hy, hr⟩ := reach K
      rcases hr with ⟨h1, -⟩ | ⟨s', hs', h2, k', hk', h3⟩
      · exact absurd h1 hmb
      · have := (code_inj (hs.symm.trans hs')).2.2
        subst this
        refine ⟨k', hk.trans hk', ?_⟩
        rw [← h2, ← h3]; exact hy
  · have := eq_top_of_upperBounds_word hall hunb hlub.1
    obtain ⟨rfl, rfl⟩ := top_le_top.mp this.le
    refine Or.inl ⟨b, fun L ↦ ?_⟩
    obtain ⟨w, hw', hwD⟩ := hunb L
    obtain ⟨y, hy, hyt, hdy⟩ := hw _ hwD
    rcases hdy with ⟨h1, h2⟩ | ⟨h0, h2, w', hww', h3⟩
    · exact absurd (Prod.ext h1 h2) hyt
    · subst h0
      refine ⟨w', hw'.trans hww'.len_le, ?_⟩
      rw [← h2, ← h3]; exact hy

/-- An unbounded set of natural numbers is infinite. -/
theorem infinite_of_unbounded {S : Set ℕ} (h : ∀ K, ∃ k, K ≤ k ∧ k ∈ S) : S.Infinite :=
  Set.infinite_of_forall_exists_gt fun K ↦ by
    obtain ⟨k, hk, hkS⟩ := h (K + 1)
    exact ⟨k, hkS, by omega⟩

/-- A set of words of unbounded lengths is infinite. -/
theorem infinite_of_unbounded_len {S : Set Word} (h : ∀ L, ∃ w : Word, L ≤ w.len ∧ w ∈ S) :
    S.Infinite := by
  apply Set.Infinite.of_image Word.len
  apply infinite_of_unbounded
  intro K
  obtain ⟨w, hw, hwS⟩ := h K
  exact ⟨w.len, hw, w, hwS, rfl⟩

/-- Appending a letter to a fixed word is injective in the letter. -/
theorem snoc_injective (s : Word) : Function.Injective s.snoc := by
  intro k k' h
  simpa [Word.snoc] using h

/-- An approximation uses infinitely many tops of a single block at a single level. -/
theorem Approx.exists_infinite {Y : Set (ℕ × ℕ)} {m n : ℕ} (h : Approx Y (m, n)) :
    ∃ a b ℓ, (ℓ = n ∨ ℓ = n + 1) ∧ {w : Word | (code a b w, ℓ) ∈ Y}.Infinite := by
  rcases h.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, -, hs⟩
  · exact ⟨m, b, n + 1, Or.inr rfl, infinite_of_unbounded_len hb⟩
  · refine ⟨a, m, n + 1, Or.inr rfl, ?_⟩
    have : ((fun k : ℕ ↦ ((k, []) : Word)) '' {k | (code a m (k, []), n + 1) ∈ Y}).Infinite :=
      (infinite_of_unbounded ha).image fun k _ k' _ h ↦ by simpa using h
    exact this.mono (by rintro _ ⟨k, hk, rfl⟩; exact hk)
  · refine ⟨a, b, n, Or.inl rfl, ?_⟩
    have : (s.snoc '' {k | (code a b (s.snoc k), n) ∈ Y}).Infinite :=
      (infinite_of_unbounded hs).image (snoc_injective s).injOn
    exact this.mono (by rintro _ ⟨k, hk, rfl⟩; exact hk)

/-- The tops above an element of `B`. -/
def above (x : BElt) : Set (ℕ × ℕ) := {t | x ≤ tp t}

/-- The set of tops above any element of `B` is approximation-closed. -/
theorem approxClosed_above (x : BElt) : ApproxClosed (above x) := by
  rintro ⟨m, n⟩ h
  cases x with
  | top m0 n0 =>
    have hfin : (above (top m0 n0)).Finite := by
      apply (Set.finite_singleton (m0, n0)).subset
      rintro ⟨m', n'⟩ ht
      obtain ⟨h1, h2⟩ := top_le_top.mp ht
      simp [h1, h2]
    exact absurd h (not_approx_of_finite hfin _)
  | num m0 n0 a0 b0 k0 =>
    have h' : Approx {t | NumReach m0 n0 a0 b0 k0 t.1 t.2} (m, n) := by
      refine h.of_subset_union_finite (Set.finite_singleton (m0, n0)) ?_
      rintro ⟨m', n'⟩ ht
      rcases ht with ⟨h1, h2⟩ | hr
      · right; simp only at h1 h2; simp [h1, h2]
      · left; exact hr
    rcases h'.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
    · exfalso
      -- the words reached from a number have bounded length
      obtain ⟨w, -, hr⟩ := hb 0
      rcases hr with ⟨hm, -, k', -, he⟩ | ⟨s0, hs0, -, k', -, he⟩
      · obtain ⟨w2, hw2, hr2⟩ := hb 1
        rcases hr2 with ⟨-, -, k'', -, he2⟩ | ⟨s1, hs1, -, -, -, -⟩
        · have := (code_inj he2).2.2; subst this; simp [Word.len] at hw2
        · exact absurd (hm.symm.trans hs1) (lt_code a0 b0 s1).ne
      · obtain ⟨w2, hw2, hr2⟩ := hb (s0.len + 2)
        rcases hr2 with ⟨hm, -, -, -, -⟩ | ⟨s1, hs1, -, k'', -, he2⟩
        · exact absurd (hm.symm.trans hs0) (lt_code a0 b0 s0).ne
        · have e3 := (code_inj (hs0.symm.trans hs1)).2.2
          subst e3
          have e2 := (code_inj he2).2.2
          rw [e2, Word.len_snoc] at hw2
          omega
    · obtain ⟨k, -, hr⟩ := ha 0
      rcases hr with ⟨hm, hn, k', -, he⟩ | ⟨s0, -, -, k', -, he⟩
      · obtain ⟨rfl, rfl, -⟩ := code_inj he
        simp only [add_left_inj] at hn
        subst hn
        exact Or.inl ⟨hm.symm ▸ rfl, rfl⟩
      · have := congrArg Word.len (code_inj he).2.2
        simp [Word.len, Word.snoc] at this
    · obtain ⟨k, -, hr⟩ := hsk 0
      rcases hr with ⟨-, -, k', -, he⟩ | ⟨s0, hs0, hn, k', -, he⟩
      · have := congrArg Word.len (code_inj he).2.2
        simp [Word.len, Word.snoc] at this
      · obtain ⟨rfl, rfl, e⟩ := code_inj he
        have : s = s0 := by
          have := congrArg Prod.fst e
          have h2 := congrArg (fun w : Word ↦ w.2.dropLast) e
          simp only [Word.snoc, List.dropLast_concat] at this h2
          exact Prod.ext this h2
        subst this
        exact Or.inl ⟨hs.trans hs0.symm ▸ rfl, hn⟩
  | word m0 n0 a0 b0 w0 =>
    have h' : Approx {t | WordReach m0 n0 a0 b0 w0 t.1 t.2} (m, n) := by
      refine h.of_subset_union_finite (Set.finite_singleton (m0, n0)) ?_
      rintro ⟨m', n'⟩ ht
      rcases ht with ⟨h1, h2⟩ | hr
      · right; simp only at h1 h2; simp [h1, h2]
      · left; exact hr
    rcases h'.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
    · obtain ⟨w, -, hm0, hn, w', -, he⟩ := hb 0
      obtain ⟨rfl, rfl, -⟩ := code_inj he
      simp only [add_left_inj] at hn
      exact Or.inl ⟨hm0.symm, hn⟩
    · exfalso
      obtain ⟨k, -, -, -, w', hw', he⟩ := ha 0
      obtain ⟨k2, hk2, -, -, w'', hw'', he2⟩ := ha (k + 1)
      have e1 := (code_inj he).2.2
      have e2 := (code_inj he2).2.2
      subst e1 e2
      have := (Word.eq_of_pre_single hw').symm.trans (Word.eq_of_pre_single hw'')
      simp at this
      omega
    · obtain ⟨k1, -, hm0, hn, w1, hw1, he1⟩ := hsk 0
      obtain ⟨k2, hk2, -, -, w2, hw2, he2⟩ := hsk (k1 + 1)
      obtain ⟨rfl, rfl, e1⟩ := code_inj he1
      obtain ⟨-, -, e2⟩ := code_inj he2
      subst e1 e2
      have hpre := Word.pre_of_pre_snoc_snoc (show k1 ≠ k2 by omega) hw1 hw2
      exact Or.inr ⟨hm0, hn, s, hpre, hs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
