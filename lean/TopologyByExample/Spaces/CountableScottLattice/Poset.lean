/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Completion
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Equiv.List
public import Mathlib.Tactic.DeriveCountable

/-!
# The countable poset underlying TBE-OP-0626

This file builds the countable poset `Pt` underlying a countable complete lattice with a
non-sober Scott topology, a variant of the construction of Miao, Xi, Li and Zhao.

The poset is a disjoint union of *rows*. Each row `r` consists of a top `top r`, a chain
`cnode r 0 < cnode r 1 < ⋯` and a tree `tnode r a l` indexed by nonempty finite words (stored
reversed, as `a :: l`, so that the prefix order on words is the suffix order on lists); the chain
and every branch of the tree have supremum `top r`. Besides the rows there are comparisons
between a node and the top of another row: for every ordered pair of rows `(n, m)` and every
reversed word `a :: l` there is a row `gad n m a l` whose top lies above
* the tree nodes of row `n` given by the suffixes of `a :: l`, and
* the chain nodes `cnode (par n m l) j` with `j ≤ a`, where `par n m [] = m` and
  `par n m (b :: l) = gad n m b l`.

## Main definitions

* `Row`, `Pt`: the rows and the points.
* `InF z r`: the point `z` is a node of another row lying below `top r`.
* the partial order on `Pt`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

/-- The rows of the poset: a base row, and a gadget row `gad n m a l` for every ordered pair of
rows and every reversed nonempty word `a :: l`. -/
inductive Row : Type
  | base : Row
  | gad : Row → Row → ℕ → List ℕ → Row
  deriving DecidableEq, Countable

/-- The points of the poset: the top of a row, a chain node, or a tree node (indexed by a
reversed nonempty word `a :: l`). -/
inductive Pt : Type
  | top : Row → Pt
  | cnode : Row → ℕ → Pt
  | tnode : Row → ℕ → List ℕ → Pt
  deriving DecidableEq, Countable

namespace Row

/-- The row whose chain feeds the gadget row `gad n m a l`: `m` if `l = []`, otherwise the
gadget row of the reversed word `l`. -/
def par (n m : Row) : List ℕ → Row
  | [] => m
  | b :: l => gad n m b l

@[simp] lemma par_nil (n m : Row) : par n m [] = m := rfl

@[simp] lemma par_cons (n m : Row) (b : ℕ) (l : List ℕ) : par n m (b :: l) = gad n m b l := rfl

end Row

open Row

namespace Pt

/-- The row of a point. -/
def rowOf : Pt → Row
  | top r => r
  | cnode r _ => r
  | tnode r _ _ => r

/-- `InF z r`: the point `z` is a node of another row lying below `top r` through the gadget
comparisons. -/
def InF : Pt → Row → Prop
  | tnode q b l', gad n _ a l => q = n ∧ (b :: l') <:+ (a :: l)
  | cnode q j, gad n m a l => q = par n m l ∧ j ≤ a
  | _, _ => False

/-- The order relation on points. -/
def le : Pt → Pt → Prop
  | top r, y => y = top r
  | cnode q k, cnode q' k' => q = q' ∧ k ≤ k'
  | tnode q a l, tnode q' a' l' => q = q' ∧ (a :: l) <:+ (a' :: l')
  | cnode q k, top r => q = r ∨ InF (cnode q k) r
  | tnode q a l, top r => q = r ∨ InF (tnode q a l) r
  | _, _ => False

lemma le_refl' : ∀ x : Pt, le x x
  | top _ => rfl
  | cnode _ _ => ⟨rfl, le_rfl⟩
  | tnode _ _ _ => ⟨rfl, List.suffix_refl _⟩

lemma InF_mono_c {q : Row} {k k' : ℕ} {r : Row} (hk : k ≤ k') (h : InF (cnode q k') r) :
    InF (cnode q k) r := by
  cases r with
  | base => exact h.elim
  | gad n m a l => exact ⟨h.1, hk.trans h.2⟩

lemma InF_mono_t {q : Row} {a a' : ℕ} {l l' : List ℕ} {r : Row}
    (hs : (a :: l) <:+ (a' :: l')) (h : InF (tnode q a' l') r) : InF (tnode q a l) r := by
  cases r with
  | base => exact h.elim
  | gad n m b l₀ => exact ⟨h.1, hs.trans h.2⟩

lemma le_trans' : ∀ x y z : Pt, le x y → le y z → le x z
  | top _, _, _, h₁, h₂ => by cases h₁; exact h₂
  | cnode _ _, cnode _ _, cnode _ _, ⟨h₁, h₁'⟩, ⟨h₂, h₂'⟩ => ⟨h₁.trans h₂, h₁'.trans h₂'⟩
  | cnode _ _, cnode _ _, top _, ⟨h₁, h₁'⟩, h₂ => by
      subst h₁
      rcases h₂ with h₂ | h₂
      · exact Or.inl h₂
      · exact Or.inr (InF_mono_c h₁' h₂)
  | cnode _ _, top _, z, h₁, h₂ => by
      simp only [le] at h₂
      subst h₂
      exact h₁
  | tnode _ _ _, tnode _ _ _, tnode _ _ _, ⟨h₁, h₁'⟩, ⟨h₂, h₂'⟩ => ⟨h₁.trans h₂, h₁'.trans h₂'⟩
  | tnode _ _ _, tnode _ _ _, top _, ⟨h₁, h₁'⟩, h₂ => by
      subst h₁
      rcases h₂ with h₂ | h₂
      · exact Or.inl h₂
      · exact Or.inr (InF_mono_t h₁' h₂)
  | tnode _ _ _, top _, z, h₁, h₂ => by
      simp only [le] at h₂
      subst h₂
      exact h₁
  | cnode _ _, tnode _ _ _, _, h₁, _ => h₁.elim
  | tnode _ _ _, cnode _ _, _, h₁, _ => h₁.elim
  | cnode _ _, cnode _ _, tnode _ _ _, _, h₂ => h₂.elim
  | tnode _ _ _, tnode _ _ _, cnode _ _, _, h₂ => h₂.elim

lemma le_antisymm' : ∀ x y : Pt, le x y → le y x → x = y
  | top _, _, h₁, _ => h₁.symm
  | _, top _, _, h₂ => h₂
  | cnode _ _, cnode _ _, ⟨h₁, h₁'⟩, ⟨_, h₂'⟩ => by subst h₁; rw [le_antisymm h₁' h₂']
  | tnode _ _ _, tnode _ _ _, ⟨h₁, h₁'⟩, ⟨_, h₂'⟩ => by
      subst h₁
      have := h₁'.eq_of_length (le_antisymm h₁'.length_le h₂'.length_le)
      simp only [List.cons.injEq] at this
      rw [this.1, this.2]
  | cnode _ _, tnode _ _ _, h₁, _ => h₁.elim
  | tnode _ _ _, cnode _ _, h₁, _ => h₁.elim

instance : PartialOrder Pt where
  le := le
  le_refl := le_refl'
  le_trans := le_trans'
  le_antisymm := le_antisymm'

@[simp] lemma top_le_iff {r : Row} {y : Pt} : top r ≤ y ↔ y = top r := Iff.rfl

lemma cnode_le_cnode {q q' : Row} {k k' : ℕ} : cnode q k ≤ cnode q' k' ↔ q = q' ∧ k ≤ k' :=
  Iff.rfl

lemma tnode_le_tnode {q q' : Row} {a a' : ℕ} {l l' : List ℕ} :
    tnode q a l ≤ tnode q' a' l' ↔ q = q' ∧ (a :: l) <:+ (a' :: l') := Iff.rfl

lemma cnode_le_top {q r : Row} {k : ℕ} : cnode q k ≤ top r ↔ q = r ∨ InF (cnode q k) r :=
  Iff.rfl

lemma tnode_le_top {q r : Row} {a : ℕ} {l : List ℕ} :
    tnode q a l ≤ top r ↔ q = r ∨ InF (tnode q a l) r := Iff.rfl

lemma not_cnode_le_tnode {q q' : Row} {k a : ℕ} {l : List ℕ} : ¬ cnode q k ≤ tnode q' a l :=
  fun h ↦ h

lemma not_tnode_le_cnode {q q' : Row} {k a : ℕ} {l : List ℕ} : ¬ tnode q a l ≤ cnode q' k :=
  fun h ↦ h

/-- Every point lies below the top of its row. -/
lemma le_top_rowOf : ∀ x : Pt, x ≤ top x.rowOf
  | top _ => le_rfl
  | cnode _ _ => Or.inl rfl
  | tnode _ _ _ => Or.inl rfl

lemma top_le_top {r r' : Row} : top r ≤ top r' ↔ r = r' := by
  rw [top_le_iff, top.injEq, eq_comm]

/-- A tree node lies below the gadget top built on its word. -/
lemma tnode_le_top_gad (n m : Row) (a : ℕ) (l : List ℕ) : tnode n a l ≤ top (gad n m a l) :=
  Or.inr ⟨rfl, List.suffix_refl _⟩

/-- A chain node of `par n m l` with index `a` lies below the top of `gad n m a l`. -/
lemma cnode_le_top_gad (n m : Row) (a : ℕ) (l : List ℕ) :
    cnode (par n m l) a ≤ top (gad n m a l) :=
  Or.inr ⟨rfl, le_rfl⟩

/-- The only upper bound of a set of chain nodes of row `r` with unbounded indices is `top r`. -/
lemma eq_top_of_unbounded_cnode {r : Row} {y : Pt}
    (h : ∀ N, ∃ k, N ≤ k ∧ cnode r k ≤ y) : y = top r := by
  cases y with
  | top r' =>
    cases r' with
    | base =>
      obtain ⟨k, -, hk | hk⟩ := h 0
      · rw [hk]
      · exact hk.elim
    | gad n m a l =>
      obtain ⟨k, hk, hk' | hk'⟩ := h (a + 1)
      · rw [hk']
      · exact absurd hk'.2 (by omega)
  | cnode r' k' =>
    obtain ⟨k, hk, hk'⟩ := h (k' + 1)
    exact absurd hk'.2 (by omega)
  | tnode r' a l =>
    obtain ⟨k, -, hk⟩ := h 0
    exact hk.elim

/-- The only upper bound of a set of tree nodes of row `r` with unbounded lengths is `top r`. -/
lemma eq_top_of_unbounded_tnode {r : Row} {y : Pt}
    (h : ∀ N, ∃ a l, N ≤ l.length ∧ tnode r a l ≤ y) : y = top r := by
  cases y with
  | top r' =>
    cases r' with
    | base =>
      obtain ⟨a, l, -, hk | hk⟩ := h 0
      · rw [hk]
      · exact hk.elim
    | gad n m b l₀ =>
      obtain ⟨a, l, hl, hk | hk⟩ := h (l₀.length + 1)
      · rw [hk]
      · have := hk.2.length_le
        simp only [List.length_cons] at this
        omega
  | cnode r' k' =>
    obtain ⟨a, l, -, hk⟩ := h 0
    exact hk.elim
  | tnode r' a' l' =>
    obtain ⟨a, l, hl, hk⟩ := h (l'.length + 1)
    have := hk.2.length_le
    simp only [List.length_cons] at this
    omega

/-- Nothing lies strictly above a top. -/
lemma eq_of_top_le {r : Row} {y : Pt} (h : top r ≤ y) : y = top r := h

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp0626
