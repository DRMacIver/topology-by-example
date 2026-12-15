/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countably many tests for a branch or an accumulation node

A branch test asks for a specified branch at a prescribed minimum level.
A node test asks for a branch following an initial part of the node, but
diverging from it before the end. The level must exceed the color of the
divergence. Two tests are compatible if they admit branches whose first
split is high at both chosen levels. For comparable nodes the low exit
from the shorter node makes this impossible at high enough levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Layers.Branches

open NodeTree (Node Near)

/-- The split is sufficiently high, allowing identical branches. -/
def High {I : Type} [LinearOrder I] (color : I → ℕ) (n : ℕ) (x y : I → Bool) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- Data for a branching construction. The special nodes used for accumulation
can be a very small subset of all countably generated initial segments. -/
structure Family (κ μ : Cardinal.{0}) where
  /-- The coordinate order. -/
  I : Type
  /-- Coordinates are ordered. -/
  [linear : LinearOrder I]
  /-- Each nonempty set of coordinates has a least one. -/
  [wf : WellFoundedLT I]
  /-- The tree has nonzero height. -/
  [ne : Nonempty I]
  /-- The coloring of the levels. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set (I → Bool)
  /-- The bound is infinite. -/
  infinite : ℵ₀ ≤ κ
  /-- There are at least as many branches as the bound. -/
  le : κ ≤ μ
  /-- The number of levels is small. -/
  mk_I : #I ≤ κ
  /-- The number of branches. -/
  mk_B : #B = μ
  /-- Only prefixes which occur on selected branches need to be counted. -/
  prefixes : ∀ i : I, #(range (fun x : B ↦ fun j : Iic i ↦ x.val j.val)) ≤ κ
  /-- High splits in every finite power. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), κ < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val
  /-- The selected special nodes. -/
  anchors : Set (Node I)
  /-- The special nodes are few. -/
  mk_anchors : #anchors ≤ κ
  /-- Each special node is a limit of branches. -/
  approach : ∀ s ∈ anchors, ∀ i ∈ s.dom, ∃ b : B, Near s i b.val
  /-- Each large set accumulates at a special node. -/
  capture : ∀ E : Set B, κ < #E → ∃ s ∈ anchors, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val

attribute [instance] Family.linear Family.wf Family.ne

variable {κ μ : Cardinal.{0}} {f : Family κ μ}

/-- Labels for ordinary and special points. -/
abbrev Label (f : Family κ μ) := f.B ⊕ f.anchors

/-- A label with a requested level. -/
abbrev Demand (f : Family κ μ) := Label f × ℕ

/-- Coordinates inspected at the indicated level. -/
def Seen {I : Type} [LinearOrder I] (s : Node I) (n : ℕ) (i : I) : Prop := ∃ k ≤ n, i ≤ s.cut k

/-- First splitting coordinate. -/
def Split {I : Type} [LinearOrder I] (b c : I → Bool) (i : I) : Prop :=
  (∀ j < i, b j = c j) ∧ b i ≠ c i

theorem exists_split {I : Type} [LinearOrder I] [WellFoundedLT I]
    {b c : I → Bool} {i : I} (h : b i ≠ c i) :
    ∃ j ≤ i, Split b c j := by
  let E := {j : I | b j ≠ c j}
  have hn : E.Nonempty := ⟨i, h⟩
  let j := WellFounded.min wellFounded_lt E hn
  refine ⟨j, le_of_not_gt (fun hi ↦ WellFounded.not_lt_min wellFounded_lt E h hi),
    fun k hk ↦ of_not_not fun he ↦ WellFounded.not_lt_min wellFounded_lt E he hk,
    WellFounded.min_mem wellFounded_lt E hn⟩

/-- Concrete realizations of a test, as a branch and level. -/
def realizes (d : Demand f) : Set (f.B × ℕ) :=
  {w | d.2 ≤ w.2 ∧ match d.1 with
    | .inl b => w.1 = b
    | .inr s =>
      (∀ i, Seen s.val d.2 i → w.1.val i = s.val.bits i) ∧
      ∃ j ∈ s.val.dom, Split w.1.val s.val.bits j ∧ f.color j < w.2}

/-- Test compatibility only requires one suitable pair of realizations. -/
def Compatible (d e : Demand f) : Prop :=
  ∃ u ∈ realizes d, ∃ v ∈ realizes e, High f.color (max u.2 v.2) u.1.val v.1.val

theorem realizes_mono (x : Label f) {m n : ℕ} (hmn : m ≤ n) :
    realizes (x, n) ⊆ realizes (x, m) := by
  rintro w ⟨hw, hx⟩
  refine ⟨hmn.trans hw, ?_⟩
  cases x with
  | inl b => exact hx
  | inr s =>
    exact ⟨fun i hi ↦ hx.1 i (by
      obtain ⟨k, hk, h⟩ := hi
      exact ⟨k, hk.trans hmn, h⟩), hx.2⟩

theorem realizes_node {s : Node f.I} (hs : s ∈ f.anchors) (n : ℕ) :
    ∃ i ∈ s.dom, ∀ b : f.B, Near s i b.val → ∃ m, (b, m) ∈ realizes (.inr ⟨s, hs⟩, n) := by
  classical
  obtain ⟨k, _, hm⟩ := Finset.exists_max_image (Finset.range (n + 1)) s.cut
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
  refine ⟨s.cut k, s.cut_mem k, fun b hb ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := hb.2
  obtain ⟨j, hj, hsplit⟩ := exists_split he
  refine ⟨max n (f.color j + 1), le_max_left _ _, ?_, j, s.mem_of_le hi hj, hsplit,
    Nat.lt_succ_self _ |>.trans_le (le_max_right _ _)⟩
  rintro a ⟨l, hl, ha⟩
  exact hb.1 a (ha.trans (hm l (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))))

theorem compatible_self (d : Demand f) : Compatible d d := by
  have hn : (realizes d).Nonempty := by
    rcases d with ⟨b | s, n⟩
    · exact ⟨(b, n), le_rfl, rfl⟩
    · obtain ⟨i, hi, h⟩ := realizes_node s.property n
      obtain ⟨b, hb⟩ := f.approach s.val s.property i hi
      obtain ⟨m, hm⟩ := h b hb
      exact ⟨(b, m), hm⟩
  obtain ⟨u, hu⟩ := hn
  exact ⟨u, hu, u, hu, fun _ _ h ↦ (h rfl).elim⟩

theorem compatible_branch {a b : f.B} {m n : ℕ} :
    Compatible (.inl a, m) (.inl b, n) ↔ High f.color (max m n) a.val b.val := by
  constructor
  · rintro ⟨⟨c, i⟩, ⟨hi, rfl⟩, ⟨d, j⟩, ⟨hj, rfl⟩, h⟩ k hk he
    exact (max_le_max hi hj).trans (h k hk he)
  · exact fun h ↦ ⟨(a, m), ⟨le_rfl, rfl⟩, (b, n), ⟨le_rfl, rfl⟩, h⟩

theorem compatible_symm {d e : Demand f} (h : Compatible d e) : Compatible e d := by
  obtain ⟨u, hu, v, hv, h⟩ := h
  refine ⟨v, hv, u, hu, ?_⟩
  rw [max_comm]
  exact fun i hi he ↦ h i (fun j hj ↦ (hi j hj).symm) he.symm

/-- Ordinary branches approximating a node eventually entail any given node test. -/
theorem captures {E : Set f.B} (he : κ < #E) :
    ∃ s : f.anchors, ∀ n, ∃ a ∈ E, ∃ m,
      realizes (.inl a, m) ⊆ realizes (.inr s, n) := by
  obtain ⟨s, hs', hs⟩ := f.capture E he
  refine ⟨⟨s, hs'⟩, fun n ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := realizes_node hs' n
  obtain ⟨a, ha, hb⟩ := hs i hi
  obtain ⟨m, hm⟩ := h a hb
  refine ⟨a, ha, m, ?_⟩
  rintro ⟨b, l⟩ ⟨hl, rfl⟩
  obtain ⟨j, hj, hsplit, hlt⟩ := hm.2.2
  exact ⟨hm.1.trans hl, hm.2.1, j, hj, hsplit, hlt.trans_le hl⟩

private def path : Label f → f.I → Bool
  | .inl b => b.val
  | .inr s => s.val.bits

private def dom : Label f → Set f.I
  | .inl _ => univ
  | .inr s => s.val.dom

private theorem determines {x : Label f} {i : f.I} (hi : i ∈ dom x) :
    ∃ n : ℕ, ∀ m ≥ n, ∀ w ∈ realizes (x, m), ∀ j ≤ i, w.1.val j = path x j := by
  cases x with
  | inl b =>
    exact ⟨0, fun _ _ _ h _ _ ↦ congrFun (congrArg Subtype.val h.2) _⟩
  | inr s =>
    obtain ⟨n, hn⟩ := (s.val.mem_iff i).mp hi
    exact ⟨n, fun _ hm _ h j hj ↦ h.2.1 j ⟨n, hm, hj.trans hn⟩⟩

private theorem excludes_extension {s : f.anchors} {n : ℕ}
    {u v : f.B × ℕ} (hu : u ∈ realizes (.inr s, n))
    (hv : ∀ i ∈ s.val.dom, v.1.val i = s.val.bits i) :
    ¬ High f.color (max u.2 v.2) u.1.val v.1.val := by
  obtain ⟨j, hj, ⟨he, hn⟩, hlt⟩ := hu.2.2
  refine fun h ↦ hlt.not_ge ((le_max_left _ _).trans (h j ?_ ?_))
  · exact fun k hk ↦ (he k hk).trans (hv k (s.val.mem_of_le hj hk.le)).symm
  · exact fun h' ↦ hn (h'.trans (hv j hj))

private theorem separates_node {s : f.anchors} {y : Label f}
    (ha : ∀ i ∈ s.val.dom, ∀ _ : i ∈ dom y, s.val.bits i = path y i)
    (hi : ∃ i ∈ dom y, i ∉ s.val.dom) :
    ∃ n, ¬ Compatible (.inr s, n) (y, n) := by
  obtain ⟨i, hy, hs⟩ := hi
  obtain ⟨n, hn⟩ := determines hy
  refine ⟨n, ?_⟩
  rintro ⟨u, hu, v, hv, h⟩
  refine excludes_extension hu ?_ h
  intro j hj
  have hji : j ≤ i := le_of_not_gt fun h ↦ hs (s.val.mem_of_le hj h.le)
  refine (hn n le_rfl v hv j hji).trans (ha j hj ?_).symm
  cases y with
  | inl b => trivial
  | inr t => exact t.val.mem_of_le hy hji

private theorem separates_compatible_paths {x y : Label f} (hne : x ≠ y)
    (ha : ∀ i ∈ dom x, ∀ _ : i ∈ dom y, path x i = path y i) :
    ∃ n, ¬ Compatible (x, n) (y, n) := by
  rcases x with a | s <;> rcases y with b | t
  · exact (hne (congrArg Sum.inl (Subtype.ext (funext fun i ↦ ha i trivial trivial)))).elim
  · refine ⟨0, ?_⟩
    intro h
    obtain ⟨u, hu, v, hv, hh⟩ := compatible_symm h
    refine excludes_extension hu ?_ hh
    intro i hi
    have hv' : v.1 = a := hv.2
    rw [hv']
    exact ha _ trivial hi
  · refine ⟨0, ?_⟩
    rintro ⟨u, hu, v, hv, hh⟩
    refine excludes_extension hu ?_ hh
    intro i hi
    have hv' : v.1 = b := hv.2
    rw [hv']
    exact (ha _ hi trivial).symm
  · by_cases hts : t.val.dom ⊆ s.val.dom
    · by_cases hst : s.val.dom ⊆ t.val.dom
      · have hd := Subset.antisymm hst hts
        refine (hne (congrArg Sum.inr (Subtype.ext (Node.ext hd (funext fun i ↦ ?_))))).elim
        by_cases hi : i ∈ s.val.dom
        · exact ha i hi (hst hi)
        exact (s.val.pad _ hi).trans (t.val.pad _ (fun h ↦ hi (hts h))).symm
      obtain ⟨n, hn⟩ := separates_node (s := t) (y := .inr s)
        (fun i hi hj ↦ (ha i hj hi).symm) (not_subset.mp hst)
      exact ⟨n, fun h ↦ hn (compatible_symm h)⟩
    exact separates_node ha (not_subset.mp hts)

/-- Distinct labels acquire incompatible tests at some common level. -/
theorem separates {x y : Label f} (hne : x ≠ y) :
    ∃ n, ¬ Compatible (x, n) (y, n) := by
  by_cases hc : ∃ i ∈ dom x, i ∈ dom y ∧ path x i ≠ path y i
  · obtain ⟨i, hx, hy, he⟩ := hc
    obtain ⟨j, hj, hsplit, hne'⟩ := exists_split he
    obtain ⟨m, hm⟩ := determines hx
    obtain ⟨n, hn⟩ := determines hy
    let k := max (f.color j + 1) (max m n)
    refine ⟨k, ?_⟩
    rintro ⟨u, hu, v, hv, hh⟩
    have hx' := hm k ((le_max_left _ _).trans (le_max_right _ _)) u hu
    have hy' := hn k ((le_max_right _ _).trans (le_max_right _ _)) v hv
    have hgt : f.color j < k := (Nat.lt_succ_self _).trans_le (le_max_left _ _)
    refine hgt.not_ge ((hu.1.trans (le_max_left _ _)).trans (hh j ?_ ?_))
    · intro l hl
      rw [hx' l (hl.le.trans hj), hy' l (hl.le.trans hj), hsplit l hl]
    · rw [hx' j hj, hy' j hj]
      exact hne'
  exact separates_compatible_paths hne fun i hx hy ↦
    of_not_not fun h ↦ hc ⟨i, hx, hy, h⟩

assert_standard_axioms separates
assert_standard_axioms captures

end TopologyByExample.Cardinals.Layers.Branches
