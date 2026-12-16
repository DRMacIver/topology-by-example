/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Completion
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Tactic.DeriveCountable
public import Mathlib.Topology.Order.ScottTopology

/-!
# `TopologyByExample.Spaces.CountableScottLattice.Bundle01`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CountableScottLattice.Poset
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableScottLattice.Lattice
section _Consolidated_002

/-!
# The Dedekind–MacNeille completion of `Pt` and its Scott topology

We equip the Dedekind–MacNeille completion `DedekindCut Pt` (a complete lattice whose elements
are determined by their left sets, which are the intersections of principal ideals of `Pt`) with
its Scott topology, and prove:

* `countable`: the completion is countable, since the left set of a cut is the whole of `Pt`, the
  principal ideal of a top, or finite;
* `isIrreducible_A`: the set `A` of cuts other than the top is irreducible;
* `not_closure_singleton_eq_A`: `A` is not the closure of a point.

The irreducibility argument follows Lemma 4.3 of Miao, Xi, Li and Zhao, transported along the
principal embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Cuts -/

lemma mem_left_iff {X : DedekindCut Pt} {x : Pt} : x ∈ X.left ↔ ∀ w ∈ X.right, x ≤ w := by
  rw [← lowerBounds_right]
  rfl

lemma mem_right_principal (x : Pt) : x ∈ (principal x).right := by
  rw [← upperBounds_left, left_principal]
  exact fun _ hy ↦ hy

lemma le_principal_of_mem_right {X : DedekindCut Pt} {w : Pt} (hw : w ∈ X.right) :
    X ≤ principal w := by
  rw [← left_subset_left_iff, left_principal]
  exact fun x hx ↦ mem_left_iff.1 hx w hw

/-- The cuts other than the top: those with a nonempty right set. -/
def A : Set (DedekindCut Pt) := {X | X.right.Nonempty}

lemma principal_mem_A (x : Pt) : principal x ∈ A := ⟨x, mem_right_principal x⟩

/-- If the upper bounds of `D` in `Pt` are exactly `top r`, then the principal cut of `top r` is
the least upper bound of the principal cuts of the members of `D`. -/
lemma isLUB_principal_image {D : Set Pt} {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) :
    IsLUB (principal '' D) (principal (top r)) := by
  constructor
  · rintro _ ⟨d, hd, rfl⟩
    exact principal_le_principal.2 ((hD _).2 rfl hd)
  · intro X hX
    rw [principal_le_iff, mem_left_iff]
    intro w hw
    have hub : w ∈ upperBounds D := fun d hd ↦ by
      have := hX ⟨d, hd, rfl⟩
      rw [principal_le_iff, mem_left_iff] at this
      exact this w hw
    rw [(hD w).1 hub]

/-! ### The Scott topology -/

instance : TopologicalSpace (DedekindCut Pt) := Topology.scott _ univ

instance : Topology.IsScott (DedekindCut Pt) univ := ⟨rfl⟩

lemma isOpen_iff' {W : Set (DedekindCut Pt)} : IsOpen W ↔ IsUpperSet W ∧ DirSupInacc W := by
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]

lemma exists_principal_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {D : Set Pt}
    (hne : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D) {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) (hr : principal (top r) ∈ W) :
    ∃ d ∈ D, principal d ∈ W := by
  have hdir' : DirectedOn (· ≤ ·) (principal '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨_, ⟨c, hc, rfl⟩, principal_le_principal.2 hac, principal_le_principal.2 hbc⟩
  obtain ⟨_, ⟨d, hd, rfl⟩, hdW⟩ :=
    (isOpen_iff'.1 hW).2 (hne.image _) hdir' (isLUB_principal_image hD) hr
  exact ⟨d, hd, hdW⟩

lemma principal_mem_of_le {W : Set (DedekindCut Pt)} (hW : IsOpen W) {x y : Pt} (hxy : x ≤ y)
    (hx : principal x ∈ W) : principal y ∈ W :=
  (isOpen_iff'.1 hW).1 (principal_le_principal.2 hxy) hx

/-- A Scott open set containing the principal cut of `top c` contains that of a chain node of
row `c`. -/
lemma exists_cnode_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {c : Row}
    (h : principal (top c) ∈ W) : ∃ a, principal (cnode c a) ∈ W := by
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := exists_principal_mem hW (range_nonempty (cnode c))
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨_, ⟨max a b, rfl⟩, ⟨rfl, le_max_left a b⟩, ⟨rfl, le_max_right a b⟩⟩)
    (r := c)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_cnode fun N ↦ ⟨N, le_rfl, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) h
  exact ⟨a, ha⟩

/-! ### The sequence built inside the second open set -/

section Seq

variable (G : List ℕ → Prop) (step : ∀ l, G l → ∃ a, G (a :: l)) (h0 : G [])

/-- The reversed words built by repeatedly applying `step`. -/
noncomputable def vseq : ℕ → {l : List ℕ // G l}
  | 0 => ⟨[], h0⟩
  | k + 1 => ⟨Classical.choose (step _ (vseq k).property) :: (vseq k).val,
      Classical.choose_spec (step _ (vseq k).property)⟩

/-- The letter added at stage `k`. -/
noncomputable def vlet (k : ℕ) : ℕ := Classical.choose (step _ (vseq G step h0 k).property)

lemma vseq_succ (k : ℕ) :
    (vseq G step h0 (k + 1)).val = vlet G step h0 k :: (vseq G step h0 k).val := rfl

lemma length_vseq (k : ℕ) : (vseq G step h0 k).val.length = k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [vseq_succ, List.length_cons, ih]

lemma vseq_suffix {k k' : ℕ} (h : k ≤ k') : (vseq G step h0 k).val <:+ (vseq G step h0 k').val := by
  induction k', h using Nat.le_induction with
  | base => exact List.suffix_refl _
  | succ k' _ ih => rw [vseq_succ]; exact ih.trans (List.suffix_cons _ _)

end Seq

/-- **Irreducibility, core step** (after Miao–Xi–Li–Zhao, Lemma 4.3): two Scott open sets
containing principal cuts of tops contain a common principal cut of a top. -/
lemma exists_common_top {W₁ W₂ : Set (DedekindCut Pt)} (h₁ : IsOpen W₁) (h₂ : IsOpen W₂)
    {n m : Row} (hn : principal (top n) ∈ W₁) (hm : principal (top m) ∈ W₂) :
    ∃ r, principal (top r) ∈ W₁ ∧ principal (top r) ∈ W₂ := by
  let G : List ℕ → Prop := fun l ↦ principal (top (par n m l)) ∈ W₂
  have step : ∀ l, G l → ∃ a, G (a :: l) := fun l hl ↦ by
    obtain ⟨a, ha⟩ := exists_cnode_mem h₂ hl
    exact ⟨a, principal_mem_of_le h₂ (cnode_le_top_gad n m a l) ha⟩
  have h0 : G [] := hm
  let f : ℕ → Pt := fun k ↦ tnode n (vlet G step h0 k) (vseq G step h0 k).val
  have hmono : Monotone f := fun k k' hkk' ↦ by
    refine ⟨rfl, ?_⟩
    rw [← vseq_succ, ← vseq_succ]
    exact vseq_suffix G step h0 (Nat.succ_le_succ hkk')
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := exists_principal_mem h₁ (range_nonempty f)
    (directedOn_range.2 hmono.directed_le) (r := n)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_tnode fun N ↦
        ⟨vlet G step h0 N, (vseq G step h0 N).val, (length_vseq G step h0 N).ge, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) hn
  refine ⟨gad n m (vlet G step h0 k) (vseq G step h0 k).val,
    principal_mem_of_le h₁ (tnode_le_top_gad _ _ _ _) hk, ?_⟩
  have := (vseq G step h0 (k + 1)).property
  simp only [G, vseq_succ, par_cons] at this
  exact this

lemma exists_top_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {X : DedekindCut Pt}
    (hX : X ∈ A) (hXW : X ∈ W) : ∃ q, principal (top q) ∈ W := by
  obtain ⟨w, hw⟩ := hX
  exact ⟨w.rowOf, principal_mem_of_le hW (le_top_rowOf w)
    ((isOpen_iff'.1 hW).1 (le_principal_of_mem_right hw) hXW)⟩

/-- The set `A` of cuts other than the top is irreducible in the Scott topology. -/
theorem isIrreducible_A : IsIrreducible A := by
  refine ⟨⟨_, principal_mem_A (top base)⟩, ?_⟩
  rintro W₁ W₂ h₁ h₂ ⟨X₁, hX₁A, hX₁W⟩ ⟨X₂, hX₂A, hX₂W⟩
  obtain ⟨n, hn⟩ := exists_top_mem h₁ hX₁A hX₁W
  obtain ⟨m, hm⟩ := exists_top_mem h₂ hX₂A hX₂W
  obtain ⟨r, hr₁, hr₂⟩ := exists_common_top h₁ h₂ hn hm
  exact ⟨_, principal_mem_A _, hr₁, hr₂⟩

/-- `A` is not the closure of a point. -/
theorem not_closure_singleton_eq_A (X : DedekindCut Pt) : closure {X} ≠ A := by
  intro h
  rw [Topology.IsScott.closure_singleton] at h
  have hX : X ∈ A := h ▸ (le_refl X)
  have h₁ : principal (top base) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  have h₂ : principal (top (gad base base 0 [])) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  obtain ⟨w, hw⟩ := hX
  rw [principal_le_iff, mem_left_iff] at h₁ h₂
  have e₁ : w = top base := h₁ w hw
  have e₂ : w = top (gad base base 0 []) := h₂ w hw
  rw [e₁] at e₂
  simp at e₂

/-! ### Countability -/

lemma finite_Iic_cnode (r : Row) (k : ℕ) : (Iic (cnode r k)).Finite := by
  refine ((finite_Iic k).image (cnode r)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp)
  | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact ⟨j, hj, rfl⟩
  | tnode q b l => exact hz.elim

/-- Tree nodes of row `r` indexed by a list (junk value on the empty list). -/
def tn (r : Row) : List ℕ → Pt
  | [] => top base
  | b :: l => tnode r b l

lemma finite_tn (r : Row) (l : List ℕ) : (tn r '' {s | s ∈ l.tails}).Finite :=
  (List.finite_toSet _).image _

lemma tnode_mem_tn {r : Row} {b : ℕ} {l' l : List ℕ} (h : (b :: l') <:+ l) :
    tnode r b l' ∈ tn r '' {s | s ∈ l.tails} :=
  ⟨b :: l', (List.mem_tails _ _).2 h, rfl⟩

lemma finite_Iic_tnode (r : Row) (a : ℕ) (l : List ℕ) : (Iic (tnode r a l)).Finite := by
  refine (finite_tn r (a :: l)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp)
  | cnode q j => exact hz.elim
  | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact tnode_mem_tn h

lemma finite_InF (r : Row) : {z | InF z r}.Finite := by
  cases r with
  | base => exact (finite_empty).subset fun z hz ↦ by cases z <;> exact hz.elim
  | gad n m a l =>
    refine ((finite_tn n (a :: l)).union ((finite_Iic a).image (cnode (par n m l)))).subset ?_
    intro z hz
    cases z with
    | top r' => exact hz.elim
    | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact Or.inr ⟨j, hj, rfl⟩
    | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact Or.inl (tnode_mem_tn h)

lemma InF_of_le_top_of_le_top {z : Pt} {r₁ r₂ : Row} (hr : r₁ ≠ r₂) (h₁ : z ≤ top r₁)
    (h₂ : z ≤ top r₂) : InF z r₁ ∨ InF z r₂ := by
  cases z with
  | top r =>
    rw [top_le_top] at h₁ h₂
    exact absurd (h₁.symm.trans h₂) hr
  | cnode q k =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁
  | tnode q a l =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁

lemma finite_Iic_inter {r₁ r₂ : Row} (hr : r₁ ≠ r₂) :
    (Iic (top r₁) ∩ Iic (top r₂)).Finite :=
  ((finite_InF r₁).union (finite_InF r₂)).subset fun _ hz ↦
    InF_of_le_top_of_le_top hr hz.1 hz.2

lemma finite_Iic_of_not_top {y : Pt} (hy : ∀ r, y ≠ top r) : (Iic y).Finite := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k => exact finite_Iic_cnode r k
  | tnode r a l => exact finite_Iic_tnode r a l

/-- The left set of a cut is everything, the principal ideal of a top, or finite. -/
lemma left_cases (X : DedekindCut Pt) :
    X.left = univ ∨ (∃ r, X.left = Iic (top r)) ∨ X.left.Finite := by
  by_cases hR : X.right.Nonempty
  · obtain ⟨w, hw⟩ := hR
    by_cases hnode : ∃ y ∈ X.right, ∀ r, y ≠ top r
    · obtain ⟨y, hy, hy'⟩ := hnode
      exact Or.inr (Or.inr ((finite_Iic_of_not_top hy').subset
        fun x hx ↦ mem_left_iff.1 hx y hy))
    push Not at hnode
    obtain ⟨r₁, rfl⟩ := hnode w hw
    by_cases hall : ∀ y ∈ X.right, y = top r₁
    · refine Or.inr (Or.inl ⟨r₁, ?_⟩)
      ext x
      rw [mem_left_iff, mem_Iic]
      exact ⟨fun h ↦ h _ hw, fun h y hy ↦ (hall y hy).symm ▸ h⟩
    push Not at hall
    obtain ⟨y, hy, hyne⟩ := hall
    obtain ⟨r₂, rfl⟩ := hnode y hy
    have hr : r₁ ≠ r₂ := fun e ↦ hyne (e ▸ rfl)
    exact Or.inr (Or.inr ((finite_Iic_inter hr).subset
      fun x hx ↦ ⟨mem_left_iff.1 hx _ hw, mem_left_iff.1 hx _ hy⟩))
  · refine Or.inl ?_
    rw [not_nonempty_iff_eq_empty] at hR
    rw [← lowerBounds_right, hR, lowerBounds_empty]

/-- The completion of `Pt` is countable. -/
instance countable : Countable (DedekindCut Pt) := by
  have hinj : Function.Injective fun X : DedekindCut Pt ↦ X.left := fun _ _ h ↦ DedekindCut.ext h
  have hfin : {s : Set Pt | s.Finite}.Countable := by
    refine (countable_ofPred_finite_subset (countable_univ (α := Pt))).mono ?_
    intro s hs
    exact ⟨hs, subset_univ s⟩
  have hS : (range fun X : DedekindCut Pt ↦ X.left).Countable := by
    refine (((countable_singleton univ).union (countable_range fun r ↦ Iic (top r))).union
      hfin).mono ?_
    rintro _ ⟨X, rfl⟩
    rcases left_cases X with h | ⟨r, h⟩ | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr ⟨r, h.symm⟩)
    · exact Or.inr h
  have := hS.to_subtype
  exact Function.Injective.countable (f := rangeFactorization fun X : DedekindCut Pt ↦ X.left)
    fun X Y h ↦ hinj (congrArg Subtype.val h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableScottLattice.Closed
section _Consolidated_003

/-!
# The cuts other than the top form a Scott closed set

The key point is that a directed family of cuts, none of them the top, has an upper bound
`principal y` with `y ∈ Pt` (this is the content of Lemma 4.4 of Miao, Xi, Li and Zhao). Let `U`
be the union of the left sets of the family. Either some left set contains a top `top r`, and
then every member lies below `principal (top r)`; or `U` contains chain nodes of some row `q` with
unbounded indices, or tree nodes of some row `q` with unbounded lengths, and then `U` lies below
`top q`; or `U` is finite (it meets at most four rows, and finitely many nodes of each), and then
`U` lies in a single member of the family.

## Main results

* `exists_upper_bound`: the upper bound described above.
* `isClosed_A`: the set `A` of cuts other than the top is Scott closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Bounds attached to points -/

/-- The last letter of the word of a gadget row. -/
def rowA : Row → ℕ
  | base => 0
  | gad _ _ a _ => a

/-- The length of the word of a gadget row, minus one. -/
def rowLen : Row → ℕ
  | base => 0
  | gad _ _ _ l => l.length

/-- A bound used when chain nodes of a row have unbounded indices. -/
def bndC : Pt → ℕ
  | top r => rowA r
  | cnode r _ => rowA r
  | tnode r a _ => rowA r + a

/-- A bound used when tree nodes of a row have unbounded lengths. -/
def bndT (z : Pt) : ℕ := rowLen z.rowOf + 1

/-- The rows other than `r` meeting the principal ideal of `top r`. -/
def infRows : Row → Finset Row
  | base => ∅
  | gad n m _ l => {n, par n m l}

lemma card_infRows_le (r : Row) : (infRows r).card ≤ 2 := by
  cases r with
  | base => simp [infRows]
  | gad n m a l => exact (Finset.card_insert_le _ _).trans (by simp)

lemma rowOf_mem_infRows {z : Pt} {r : Row} (h : InF z r) : z.rowOf ∈ infRows r := by
  cases r with
  | base => cases z <;> exact h.elim
  | gad n m a l =>
    cases z with
    | top _ => exact h.elim
    | cnode q j => obtain ⟨rfl, -⟩ := h; simp [infRows, rowOf]
    | tnode q b l' => obtain ⟨rfl, -⟩ := h; simp [infRows, rowOf]

lemma rowOf_eq_of_le_node {z y : Pt} (hy : ∀ r, y ≠ top r) (h : z ≤ y) : z.rowOf = y.rowOf := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp)
    | cnode q j => exact h.1
    | tnode _ _ _ => exact h.elim
  | tnode r a l =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp)
    | cnode _ _ => exact h.elim
    | tnode q b l' => exact h.1

/-- If a top above a chain node of row `q` with a large index lies above `z`, then `z` lies below
`top q`. -/
lemma le_top_of_cnode {q : Row} {k : ℕ} {z w : Pt} (hcw : cnode q k ≤ w) (hzw : z ≤ w)
    (hk : bndC z < k) : z ≤ top q := by
  cases w with
  | top r =>
    rcases hcw with rfl | hcw
    · exact hzw
    cases r with
    | base => exact hcw.elim
    | gad n m a l =>
      obtain ⟨rfl, hka⟩ := hcw
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndC, rowA] at hk
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndC, rowA] at hk
          omega
        · exact Or.inl rfl
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, hs⟩
        · simp only [bndC, rowA] at hk
          omega
        rcases List.suffix_cons_iff.1 hs with he | hs
        · simp only [List.cons.injEq] at he
          simp only [bndC] at hk
          omega
        cases l with
        | nil => exact absurd (List.suffix_nil.1 hs) (by simp)
        | cons c l'' => exact Or.inr ⟨rfl, hs⟩
  | cnode q' k' =>
    obtain ⟨rfl, -⟩ := hcw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp)
    | cnode q'' j => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl
    | tnode _ _ _ => exact hzw.elim
  | tnode _ _ _ => exact hcw.elim

/-- If a top above a long tree node of row `q` lies above `z`, then `z` lies below `top q`. -/
lemma le_top_of_tnode {q : Row} {a : ℕ} {l : List ℕ} {z w : Pt} (htw : tnode q a l ≤ w)
    (hzw : z ≤ w) (hl : bndT z < l.length) : z ≤ top q := by
  cases w with
  | top r =>
    rcases htw with rfl | htw
    · exact hzw
    cases r with
    | base => exact htw.elim
    | gad n m a' l₀ =>
      obtain ⟨rfl, hs⟩ := htw
      have hlen := hs.length_le
      simp only [List.length_cons] at hlen
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndT, rowOf, rowLen] at hl
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        cases l₀ with
        | nil => simp only [List.length_nil] at hlen; omega
        | cons c l₁ =>
          simp only [bndT, rowOf, par_cons, rowLen, List.length_cons] at hl hlen
          omega
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        · exact Or.inl rfl
  | cnode _ _ => exact htw.elim
  | tnode q' a' l' =>
    obtain ⟨rfl, -⟩ := htw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp)
    | cnode _ _ => exact hzw.elim
    | tnode q'' b l'' => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl

/-- A set of lists, pairwise comparable for the suffix order and of bounded length, is finite. -/
lemma finite_of_suffix_chain {S : Set (List ℕ)} {B : ℕ} (hB : ∀ s ∈ S, s.length ≤ B)
    (hc : ∀ s ∈ S, ∀ t ∈ S, s <:+ t ∨ t <:+ s) : S.Finite := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact finite_empty
  have hbdd : BddAbove (List.length '' S) := ⟨B, by rintro _ ⟨s, hs, rfl⟩; exact hB s hs⟩
  obtain ⟨s₀, hs₀, hlen⟩ := Nat.sSup_mem (hne.image _) hbdd
  refine (List.finite_toSet s₀.tails).subset fun t ht ↦ ?_
  change t ∈ s₀.tails
  rw [List.mem_tails]
  rcases hc t ht s₀ hs₀ with h | h
  · exact h
  · have : t.length ≤ s₀.length := hlen ▸ le_csSup hbdd ⟨t, ht, rfl⟩
    rw [h.eq_of_length (le_antisymm h.length_le this)]

/-! ### Directed families of cuts -/

section Directed

variable {d : Set (DedekindCut Pt)} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)

include hne hdir in
lemma exists_mem_forall_mem_left (S : Finset Pt) (hS : ∀ z ∈ S, ∃ X ∈ d, z ∈ X.left) :
    ∃ Z ∈ d, ∀ z ∈ S, z ∈ Z.left := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    obtain ⟨X, hX⟩ := hne
    exact ⟨X, hX, by simp⟩
  | insert z S _ ih =>
    obtain ⟨Z₁, hZ₁, h₁⟩ := ih fun y hy ↦ hS y (Finset.mem_insert_of_mem hy)
    obtain ⟨X, hX, hz⟩ := hS z (Finset.mem_insert_self z S)
    obtain ⟨Z, hZ, hZ₁Z, hXZ⟩ := hdir Z₁ hZ₁ X hX
    refine ⟨Z, hZ, fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.1 hy with rfl | hy
    · exact left_subset_left_iff.2 hXZ hz
    · exact left_subset_left_iff.2 hZ₁Z (h₁ y hy)

include hdir in
lemma exists_mem_two {z₁ z₂ : Pt} (h₁ : ∃ X ∈ d, z₁ ∈ X.left) (h₂ : ∃ X ∈ d, z₂ ∈ X.left) :
    ∃ Z ∈ d, z₁ ∈ Z.left ∧ z₂ ∈ Z.left := by
  obtain ⟨X₁, hX₁, hz₁⟩ := h₁
  obtain ⟨X₂, hX₂, hz₂⟩ := h₂
  obtain ⟨Z, hZ, h₁Z, h₂Z⟩ := hdir X₁ hX₁ X₂ hX₂
  exact ⟨Z, hZ, left_subset_left_iff.2 h₁Z hz₁, left_subset_left_iff.2 h₂Z hz₂⟩

end Directed

lemma exists_right_ne_top {Z : DedekindCut Pt} {r : Row} (hr : top r ∉ Z.left) :
    ∃ w ∈ Z.right, w ≠ top r := by
  by_contra! h
  exact hr (mem_left_iff.2 fun w hw ↦ (h w hw).symm ▸ le_rfl)

/-- A cut other than the top whose left set contains no top has its left set inside at most four
rows. -/
lemma exists_rows {Z : DedekindCut Pt} (hZ : Z ∈ A) (hT : ∀ r, top r ∉ Z.left) :
    ∃ R : Finset Row, R.card ≤ 4 ∧ ∀ z ∈ Z.left, z.rowOf ∈ R := by
  classical
  obtain ⟨w₁, hw₁⟩ := hZ
  by_cases h₁ : ∃ r, w₁ = top r
  · obtain ⟨r₁, rfl⟩ := h₁
    obtain ⟨w₂, hw₂, hne⟩ := exists_right_ne_top (hT r₁)
    by_cases h₂ : ∃ r, w₂ = top r
    · obtain ⟨r₂, rfl⟩ := h₂
      have hr : r₁ ≠ r₂ := fun e ↦ hne (e ▸ rfl)
      refine ⟨infRows r₁ ∪ infRows r₂, ?_, fun z hz ↦ ?_⟩
      · exact (Finset.card_union_le _ _).trans
          (by have := card_infRows_le r₁; have := card_infRows_le r₂; omega)
      · rcases InF_of_le_top_of_le_top hr (mem_left_iff.1 hz _ hw₁)
          (mem_left_iff.1 hz _ hw₂) with h | h
        · exact Finset.mem_union_left _ (rowOf_mem_infRows h)
        · exact Finset.mem_union_right _ (rowOf_mem_infRows h)
    · push Not at h₂
      exact ⟨{w₂.rowOf}, by simp, fun z hz ↦ by
        rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₂ (mem_left_iff.1 hz _ hw₂)⟩
  · push Not at h₁
    exact ⟨{w₁.rowOf}, by simp, fun z hz ↦ by
      rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₁ (mem_left_iff.1 hz _ hw₁)⟩

/-- **Directed families are bounded** (after Miao–Xi–Li–Zhao, Lemma 4.4): a nonempty directed
family of cuts, none of them the top, lies below the principal cut of some point. -/
theorem exists_upper_bound {d : Set (DedekindCut Pt)} (hne : d.Nonempty)
    (hdir : DirectedOn (· ≤ ·) d) (hA : d ⊆ A) : ∃ y : Pt, ∀ X ∈ d, X.left ⊆ Iic y := by
  classical
  set U : Set Pt := {z | ∃ X ∈ d, z ∈ X.left} with hU
  have hsub : ∀ X ∈ d, X.left ⊆ U := fun X hX z hz ↦ ⟨X, hX, hz⟩
  -- Case 1: some left set contains a top.
  by_cases hT : ∃ X ∈ d, ∃ r, top r ∈ X.left
  · obtain ⟨X, hX, r, hr⟩ := hT
    refine ⟨top r, fun X' hX' z hz ↦ ?_⟩
    obtain ⟨Z, hZ, hXZ, hX'Z⟩ := hdir X hX X' hX'
    obtain ⟨w, hw⟩ := hA hZ
    have hrw : top r ≤ w := mem_left_iff.1 (left_subset_left_iff.2 hXZ hr) w hw
    rw [top_le_iff] at hrw
    subst hrw
    exact mem_left_iff.1 (left_subset_left_iff.2 hX'Z hz) _ hw
  push Not at hT
  -- Case 2: unbounded chain nodes in some row.
  by_cases hC : ∃ q, ∀ N, ∃ k, N ≤ k ∧ cnode q k ∈ U
  · obtain ⟨q, hq⟩ := hC
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨k, hk, hkU⟩ := hq (bndC z + 1)
    obtain ⟨Z, hZ, hzZ, hkZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hkU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_cnode (mem_left_iff.1 hkZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hC
  -- Case 3: unbounded tree nodes in some row.
  by_cases hTr : ∃ q, ∀ N, ∃ a l, N ≤ l.length ∧ tnode q a l ∈ U
  · obtain ⟨q, hq⟩ := hTr
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨a, l, hl, hlU⟩ := hq (bndT z + 1)
    obtain ⟨Z, hZ, hzZ, hlZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hlU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_tnode (mem_left_iff.1 hlZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hTr
  -- Case 4: `U` is finite.
  have hnoTop : ∀ r, top r ∉ U := fun r ⟨X, hX, h⟩ ↦ hT X hX r h
  -- Tree nodes of a row in `U` are pairwise comparable.
  have hcomp : ∀ q a l a' l', tnode q a l ∈ U → tnode q a' l' ∈ U →
      (a :: l) <:+ (a' :: l') ∨ (a' :: l') <:+ (a :: l) := by
    intro q a l a' l' h h'
    obtain ⟨Z, hZ, hz, hz'⟩ := exists_mem_two hdir h h'
    obtain ⟨w, hw, hwne⟩ := exists_right_ne_top (hT Z hZ q)
    have e := mem_left_iff.1 hz w hw
    have e' := mem_left_iff.1 hz' w hw
    cases w with
    | top r =>
      rcases e with rfl | e
      · exact absurd rfl hwne
      rcases e' with rfl | e'
      · exact absurd rfl hwne
      cases r with
      | base => exact e.elim
      | gad n m b l₀ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
    | cnode _ _ => exact e.elim
    | tnode _ _ _ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
  -- Each row meets `U` in a finite set.
  have hrow : ∀ q, (U ∩ {z | z.rowOf = q}).Finite := by
    intro q
    obtain ⟨N, hN⟩ := hC q
    obtain ⟨N', hN'⟩ := hTr q
    let S : Set (List ℕ) := {s | ∃ a l, s = a :: l ∧ tnode q a l ∈ U}
    have hS : S.Finite := by
      refine finite_of_suffix_chain (B := N') ?_ ?_
      · rintro _ ⟨a, l, rfl, h⟩
        by_contra! hlt
        exact hN' a l (by simp only [List.length_cons] at hlt; omega) h
      · rintro _ ⟨a, l, rfl, h⟩ _ ⟨a', l', rfl, h'⟩
        exact hcomp q a l a' l' h h'
    refine ((hS.image (tn q)).union ((finite_Iio N).image (cnode q))).subset ?_
    rintro z ⟨hzU, hzq⟩
    cases z with
    | top r => exact absurd hzU (hnoTop r)
    | cnode q' k =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inr ⟨k, lt_of_not_ge fun h ↦ hN k h hzU, rfl⟩
    | tnode q' a l =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inl ⟨a :: l, ⟨a, l, rfl, hzU⟩, rfl⟩
  -- `U` meets finitely many rows.
  have hrows : (Pt.rowOf '' U).Finite := by
    by_contra hinf
    obtain ⟨R, hRsub, hRcard⟩ := Set.Infinite.exists_subset_card_eq hinf 5
    have hch : ∀ q, ∃ z, q ∈ Pt.rowOf '' U → z ∈ U ∧ z.rowOf = q := fun q ↦ by
      by_cases hq : q ∈ Pt.rowOf '' U
      · obtain ⟨z, hz, rfl⟩ := hq
        exact ⟨z, fun _ ↦ ⟨hz, rfl⟩⟩
      · exact ⟨top base, fun h ↦ absurd h hq⟩
    choose g hg using hch
    obtain ⟨Z, hZ, hgZ⟩ := exists_mem_forall_mem_left hne hdir (R.image g) fun z hz ↦ by
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hz
      exact (hg q (hRsub hq)).1
    obtain ⟨R₄, hR₄, hR₄mem⟩ := exists_rows (hA hZ) (hT Z hZ)
    have hRR : R ⊆ R₄ := fun q hq ↦ by
      have := hR₄mem _ (hgZ _ (Finset.mem_image_of_mem g hq))
      rwa [(hg q (hRsub hq)).2] at this
    have := Finset.card_le_card hRR
    omega
  have hUfin : U.Finite := by
    refine (hrows.biUnion fun q _ ↦ hrow q).subset fun z hz ↦ ?_
    exact mem_biUnion (mem_image_of_mem _ hz) ⟨hz, rfl⟩
  obtain ⟨Z, hZ, hUZ⟩ := exists_mem_forall_mem_left hne hdir hUfin.toFinset
    fun z hz ↦ (hUfin.mem_toFinset.1 hz)
  obtain ⟨w, hw⟩ := hA hZ
  refine ⟨w, fun X hX z hz ↦ ?_⟩
  exact mem_left_iff.1 (hUZ z (hUfin.mem_toFinset.2 (hsub X hX hz))) w hw

/-- The set `A` of cuts other than the top is closed in the Scott topology. -/
theorem isClosed_A : IsClosed A := by
  rw [Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  refine ⟨fun X Y hYX hX ↦ ?_, fun d hdA hne hdir a ha ↦ ?_⟩
  · obtain ⟨w, hw⟩ := hX
    exact ⟨w, right_subset_right_iff.2 hYX hw⟩
  · obtain ⟨y, hy⟩ := exists_upper_bound hne hdir hdA
    have hle : a ≤ principal y := ha.2 fun X hX ↦ by
      rw [← left_subset_left_iff, left_principal]
      exact hy X hX
    exact ⟨y, right_subset_right_iff.2 hle (mem_right_principal y)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end

end _Consolidated_003
