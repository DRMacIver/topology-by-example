/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwistedBranches
public import Mathlib.Order.PiLex
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A twisted three-sheeted covering

Over the nodes, which are isolated, and over a family of branches, which are limits of their
nodes, take three sheets. The sheets over the nodes of a branch converge to the sheets over the
branch after a shift by the potential. This gives a Hausdorff space with an open tournament: the
three points over one base point are ordered cyclically, a point over a predecessor is compared
with a point over a node through the label of the pair, and all other pairs are compared through
the words of their base points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedCovering

open NodeSystem

/-- A node system with a family of branches having distinct limits. -/
structure Twist extends NodeSystem where
  /-- The index set of the branches. -/
  Y : Type
  /-- The nodes of a branch. -/
  S : Y → Set I
  /-- The potential along a branch. -/
  h : Y → I → ZMod 3
  /-- The limit of a branch. -/
  x : Y → ℕ → Bool
  /-- Distinct branches have distinct limits. -/
  x_inj : Injective x
  /-- The branches. -/
  branch : ∀ y, Branch (N := toNodeSystem) (S y) (h y) (x y)

namespace Twist

variable (T : Twist)

/-- The points: three sheets over the nodes and the branches. -/
def Point : Type := (T.I ⊕ T.Y) × ZMod 3

variable {T}

/-- The point of sheet `p` over a node. -/
def node (i : T.I) (p : ZMod 3) : T.Point := (Sum.inl i, p)

/-- The point of sheet `p` over a branch. -/
def lim (y : T.Y) (p : ZMod 3) : T.Point := (Sum.inr y, p)

theorem point_eq {u v : T.Point} : u = v ↔ u.1 = v.1 ∧ u.2 = v.2 := Prod.ext_iff

theorem lim_eq_lim {y y' : T.Y} {p p' : ZMod 3} : lim y p = lim y' p' ↔ y = y' ∧ p = p' := by
  rw [point_eq]
  exact and_congr_left' Sum.inr_injective.eq_iff

theorem node_eq_node {i j : T.I} {p p' : ZMod 3} : node i p = node j p' ↔ i = j ∧ p = p' := by
  rw [point_eq]
  exact and_congr_left' Sum.inl_injective.eq_iff

theorem node_ne_lim (i : T.I) (y : T.Y) (p q : ZMod 3) : node i p ≠ lim y q := fun h ↦
  Sum.inl_ne_inr (point_eq.mp h).1

/-- A set is open when it contains, with a point over a branch, almost all points over the nodes
of the branch in the shifted sheet. -/
instance : TopologicalSpace T.Point where
  IsOpen U := ∀ y p, lim y p ∈ U → {j ∈ T.S y | node j (p + T.h y j) ∉ U}.Finite
  isOpen_univ := fun y p _ ↦ finite_empty.subset fun j hj ↦ hj.2 (mem_univ _)
  isOpen_inter := fun U V hU hV y p hm ↦ by
    refine ((hU y p hm.1).union (hV y p hm.2)).subset fun j hj ↦ ?_
    by_cases h : node j (p + T.h y j) ∈ U
    · exact Or.inr ⟨hj.1, fun hV ↦ hj.2 ⟨h, hV⟩⟩
    · exact Or.inl ⟨hj.1, h⟩
  isOpen_sUnion := fun s hs y p hm ↦ by
    obtain ⟨U, hU, hyU⟩ := hm
    exact (hs U hU y p hyU).subset fun j hj ↦ ⟨hj.1, fun h ↦ hj.2 ⟨U, hU, h⟩⟩

theorem isOpen_iff {U : Set T.Point} :
    IsOpen U ↔ ∀ y p, lim y p ∈ U → {j ∈ T.S y | node j (p + T.h y j) ∉ U}.Finite := Iff.rfl

theorem isOpen_node (i : T.I) (p : ZMod 3) : IsOpen {node i p} := by
  intro y q hy
  exact (node_ne_lim i y p q (mem_singleton_iff.mp hy).symm).elim

/-- The basic neighbourhood of a point over a branch omitting finitely many nodes. -/
def nbhd (F : Set T.I) (y : T.Y) (p : ZMod 3) : Set T.Point :=
  insert (lim y p) ((fun j ↦ node j (p + T.h y j)) '' (T.S y \ F))

theorem isOpen_nbhd {F : Set T.I} (hF : F.Finite) (y : T.Y) (p : ZMod 3) :
    IsOpen (nbhd F y p) := by
  intro y' p' hy
  have he : y' = y ∧ p' = p := by
    rcases hy with hy | ⟨j, -, hj⟩
    · exact lim_eq_lim.mp hy
    · exact (node_ne_lim _ _ _ _ hj).elim
  obtain ⟨rfl, rfl⟩ := he
  exact hF.subset fun j hj ↦ by_contra fun hjF ↦
    hj.2 (Or.inr ⟨j, ⟨hj.1, hjF⟩, rfl⟩)

theorem lim_mem_nbhd (F : Set T.I) (y : T.Y) (p : ZMod 3) : lim y p ∈ nbhd F y p :=
  mem_insert _ _

theorem node_mem_nbhd {F : Set T.I} {y : T.Y} {p q : ZMod 3} {i : T.I} :
    node i q ∈ nbhd F y p ↔ i ∈ T.S y ∧ i ∉ F ∧ q = p + T.h y i := by
  constructor
  · rintro (h | ⟨j, hj, he⟩)
    · exact (node_ne_lim _ _ _ _ h).elim
    · obtain ⟨rfl, rfl⟩ := node_eq_node.mp he
      exact ⟨hj.1, hj.2, rfl⟩
  · rintro ⟨h1, h2, rfl⟩
    exact Or.inr ⟨i, ⟨h1, h2⟩, rfl⟩

/-- Every point is over a node or over a branch. -/
theorem point_cases (u : T.Point) : (∃ i p, u = node i p) ∨ ∃ y p, u = lim y p := by
  rcases u with ⟨i | y, p⟩
  · exact Or.inl ⟨i, p, rfl⟩
  · exact Or.inr ⟨y, p, rfl⟩

/-- Two branches have distinct words from some place on. -/
theorem exists_diff {y y' : T.Y} (h : y ≠ y') : ∃ m, T.x y m ≠ T.x y' m := by
  by_contra! hc
  exact h (T.x_inj (funext hc))

/-- Two branches share only finitely many nodes. -/
theorem finite_common {y y' : T.Y} (h : y ≠ y') : (T.S y ∩ T.S y').Finite := by
  obtain ⟨m, hm⟩ := exists_diff h
  refine ((T.branch y).finite_short m).subset fun j hj ↦ ⟨hj.1, not_lt.mp fun hlt ↦ hm ?_⟩
  rw [← (T.branch y).word_eq j hj.1 m hlt, (T.branch y').word_eq j hj.2 m hlt]

instance : T2Space T.Point := by
  refine ⟨fun u v huv ↦ ?_⟩
  -- a point over a node and a point over a branch
  have hmix (i : T.I) (q : ZMod 3) (y : T.Y) (p : ZMod 3) :
      Disjoint {node i q} (nbhd {i} y p) := by
    rw [disjoint_singleton_left, node_mem_nbhd]
    exact fun h ↦ h.2.1 rfl
  rcases point_cases u with ⟨i, p, rfl⟩ | ⟨y, p, rfl⟩ <;>
    rcases point_cases v with ⟨i', p', rfl⟩ | ⟨y', p', rfl⟩
  · exact ⟨_, _, isOpen_node i p, isOpen_node i' p', rfl, rfl, by
      rwa [disjoint_singleton_left, mem_singleton_iff]⟩
  · exact ⟨_, _, isOpen_node i p, isOpen_nbhd (finite_singleton i) y' p', rfl,
      lim_mem_nbhd _ _ _, hmix i p y' p'⟩
  · exact ⟨_, _, isOpen_nbhd (finite_singleton i') y p, isOpen_node i' p', lim_mem_nbhd _ _ _,
      rfl, (hmix i' p' y p).symm⟩
  · refine ⟨_, _, isOpen_nbhd (F := {j | y ≠ y' ∧ j ∈ T.S y ∩ T.S y'}) ?_ y p,
      isOpen_nbhd (F := ∅) finite_empty y' p', lim_mem_nbhd _ _ _, lim_mem_nbhd _ _ _, ?_⟩
    · by_cases h : y = y'
      · simp [h]
      · simpa [h] using finite_common h
    · rw [disjoint_left]
      intro w hw hw'
      rcases point_cases w with ⟨i, q, rfl⟩ | ⟨z, q, rfl⟩
      · rw [node_mem_nbhd] at hw hw'
        by_cases hy : y = y'
        · subst hy
          have : p = p' := add_right_cancel (hw.2.2.symm.trans hw'.2.2)
          exact huv (this ▸ rfl)
        · exact hw.2.1 ⟨hy, hw.1, hw'.1⟩
      · have h1 : lim z q = lim y p := by
          rcases hw with h | ⟨j, -, hj⟩
          · exact h
          · exact (node_ne_lim _ _ _ _ hj).elim
        have h2 : lim z q = lim y' p' := by
          rcases hw' with h | ⟨j, -, hj⟩
          · exact h
          · exact (node_ne_lim _ _ _ _ hj).elim
        exact huv (h1.symm.trans h2)

/-! ### The tournament -/

/-- The digits used to compare base points: `0` and `2` for the letters of a word, `1` after its
end. -/
def digit : T.I ⊕ T.Y → ℕ → Fin 3
  | Sum.inl i, k => if hk : k < (T.word i).length then (if (T.word i)[k] then 2 else 0) else 1
  | Sum.inr y, k => if T.x y k then 2 else 0

theorem digit_eq {y : T.Y} {j : T.I} (hj : j ∈ T.S y) {k : ℕ} (hk : k < (T.word j).length) :
    digit (Sum.inl j) k = digit (Sum.inr y) k := by
  simp only [digit, dite_eq_left hk, (T.branch y).word_eq j hj k hk]

/-- A node precedes another base point if it is a predecessor or lies on the branch. -/
def near : T.I ⊕ T.Y → T.I ⊕ T.Y → Prop
  | Sum.inl i, Sum.inl j => i ∈ T.pred j
  | Sum.inl i, Sum.inr y => i ∈ T.S y
  | Sum.inr _, _ => False

/-- The label of a near pair. -/
def label : T.I ⊕ T.Y → T.I ⊕ T.Y → ZMod 3
  | Sum.inl i, Sum.inl j => T.lab i j
  | Sum.inl i, Sum.inr y => -T.h y i
  | Sum.inr _, _ => 0

theorem near_asymm {b b' : T.I ⊕ T.Y} (h : near b b') : ¬near b' b := by
  rcases b with i | y <;> rcases b' with j | y'
  · exact fun h' ↦ absurd (T.word_lt j i h).2 (T.word_lt i j h').2.not_gt
  · exact id
  · exact fun _ ↦ h
  · exact fun _ ↦ h

theorem near_ne {b b' : T.I ⊕ T.Y} (h : near b b') : b ≠ b' := by
  rintro rfl
  exact near_asymm h h

open Classical in
/-- Some linear order on the base points. -/
@[instance_reducible] noncomputable def tieOrder : LinearOrder (T.I ⊕ T.Y) :=
  linearOrderOfSTO WellOrderingRel

/-- Comparison of base points at the first different digit, ties being broken arbitrarily. -/
def prec (b b' : T.I ⊕ T.Y) : Prop :=
  toLex (digit b) < toLex (digit b') ∨ digit b = digit b' ∧ tieOrder.lt b b'

theorem prec_trichotomy {b b' : T.I ⊕ T.Y} (h : b ≠ b') : prec b b' ↔ ¬prec b' b := by
  unfold prec
  have ht : tieOrder.lt b b' ↔ ¬tieOrder.lt b' b := by
    let := tieOrder (T := T)
    exact ⟨fun h ↦ lt_asymm (α := T.I ⊕ T.Y) h,
      fun h' ↦ lt_of_le_of_ne (α := T.I ⊕ T.Y) (not_lt.mp h') h⟩
  rcases lt_trichotomy (toLex (digit b)) (toLex (digit b')) with hl | he | hl
  · have hne : digit b' ≠ digit b := fun h ↦ hl.ne (congrArg toLex h.symm)
    exact iff_of_true (Or.inl hl) (not_or.mpr ⟨hl.not_gt, fun h ↦ hne h.1⟩)
  · have he' : digit b = digit b' := he
    have hi : ¬toLex (digit b') < toLex (digit b') := lt_irrefl _
    rw [he', or_iff_right hi, or_iff_right hi, ht, and_iff_right rfl, and_iff_right rfl]
  · have hne : digit b ≠ digit b' := fun h ↦ hl.ne' (congrArg toLex h)
    exact iff_of_false (not_or.mpr ⟨hl.not_gt, fun h ↦ hne h.1⟩) (not_not.mpr (Or.inl hl))

/-- Comparison at the first different digit. -/
theorem prec_iff_of_digit {b b' : T.I ⊕ T.Y} {m : ℕ} (heq : ∀ k < m, digit b k = digit b' k)
    (hm : digit b m ≠ digit b' m) : prec b b' ↔ digit b m < digit b' m := by
  have key {b b' : T.I ⊕ T.Y} (heq : ∀ k < m, digit b k = digit b' k)
      (hlt : digit b m < digit b' m) : toLex (digit b) < toLex (digit b') :=
    ⟨m, heq, hlt⟩
  constructor
  · intro h
    by_contra hn
    have := key (fun k hk ↦ (heq k hk).symm) (lt_of_le_of_ne (not_lt.mp hn) hm.symm)
    rcases h with h | h
    · exact lt_asymm h this
    · exact hm (congrFun h.1 m)
  · exact fun h ↦ Or.inl (key heq h)

/-- The comparison is unchanged if the digits up to the first difference are. -/
theorem prec_congr {b b' c c' : T.I ⊕ T.Y} {m : ℕ} (heq : ∀ k < m, digit b k = digit b' k)
    (hm : digit b m ≠ digit b' m) (hb : ∀ k ≤ m, digit c k = digit b k)
    (hb' : ∀ k ≤ m, digit c' k = digit b' k) : prec c c' ↔ prec b b' := by
  rw [prec_iff_of_digit heq hm, prec_iff_of_digit (b := c) (b' := c') (m := m), hb m le_rfl,
    hb' m le_rfl]
  · exact fun k hk ↦ by rw [hb k hk.le, hb' k hk.le, heq k hk]
  · rwa [hb m le_rfl, hb' m le_rfl]

open Classical in
/-- The tournament on the points. -/
def Under (u v : T.Point) : Prop :=
  if u.1 = v.1 then v.2 = u.2 + 1
  else if near u.1 v.1 then v.2 - u.2 - label u.1 v.1 ≠ 2
  else if near v.1 u.1 then u.2 - v.2 - label v.1 u.1 = 2
  else prec u.1 v.1

theorem below_same {b : T.I ⊕ T.Y} {p q : ZMod 3} :
    Under (T := T) (b, p) (b, q) ↔ q = p + 1 := by
  simp [Under]

theorem below_near {b b' : T.I ⊕ T.Y} {p q : ZMod 3} (h : near b b') :
    Under (T := T) (b, p) (b', q) ↔ q - p - label b b' ≠ 2 := by
  simp [Under, near_ne h, h]

theorem below_near' {b b' : T.I ⊕ T.Y} {p q : ZMod 3} (h : near b' b) :
    Under (T := T) (b, p) (b', q) ↔ p - q - label b' b = 2 := by
  simp [Under, (near_ne h).symm, h, near_asymm h]

theorem below_far {b b' : T.I ⊕ T.Y} {p q : ZMod 3} (hne : b ≠ b') (h : ¬near b b')
    (h' : ¬near b' b) : Under (T := T) (b, p) (b', q) ↔ prec b b' := by
  simp [Under, hne, h, h']

/-- Of two distinct points exactly one is below the other. -/
theorem below_iff_not {u v : T.Point} (h : u ≠ v) : Under u v ↔ ¬Under v u := by
  obtain ⟨b, p⟩ := u
  obtain ⟨b', q⟩ := v
  by_cases hb : b = b'
  · subst hb
    have hpq : p ≠ q := fun hc ↦ h (hc ▸ rfl)
    rw [below_same, below_same]
    clear h
    revert p q
    decide
  by_cases h1 : near b b'
  · rw [below_near h1, below_near' h1]
  by_cases h2 : near b' b
  · rw [below_near' h2, below_near h2, not_not]
  · rw [below_far hb h1 h2, below_far (Ne.symm hb) h2 h1, prec_trichotomy hb]

end Twist

end TopologyByExample.OpenProblems.Resolved.TwistedCovering
