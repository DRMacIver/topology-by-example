/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayer
public import TopologyByExample.Cardinals.LargePowerTree
import TopologyByExample.Cardinals.ForcingBaseTwin006

/-!
# `TopologyByExample.Cardinals.LargePowerSingularMerge`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerSingularTests
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerSingularConditions
section _Consolidated_002

/-!
# Conditions made of compatible branch tests

A condition is a finite list of pairwise compatible demands, with no
multiplicities. A stronger condition can replace each demand by a more
specific one. In a finite tuple of conditions we can replace the branches
by numbered slots and record initial segments that distinguish the slots.
Only prefixes of selected branches are needed in the descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}}

/-- A finite collection of pairwise compatible demands. -/
@[ext] structure Condition (f : Family κ μ) where
  /-- The collection. -/
  val : Finset (Demand f)
  /-- Every two demands can be met together. -/
  good : ∀ d ∈ val, ∀ e ∈ val, Compatible d e

variable {f : Family κ μ}

instance : Preorder (Condition f) where
  le p q := ∀ d ∈ p.val, ∃ e ∈ q.val, realizes e ⊆ realizes d
  le_refl _ _ hd := ⟨_, hd, Subset.rfl⟩
  le_trans _ _ _ h₁ h₂ d hd := by
    obtain ⟨e, he, hde⟩ := h₁ d hd
    obtain ⟨g, hg, heg⟩ := h₂ e he
    exact ⟨g, hg, heg.trans hde⟩

/-- No requirements. -/
def emptyCondition (f : Family κ μ) : Condition f := ⟨∅, by simp⟩

theorem emptyCondition_le (p : Condition f) : emptyCondition f ≤ p :=
  fun _ h ↦ (Finset.notMem_empty _ h).elim

/-- A single demand, as a condition. -/
def test (x : Label f) (n : ℕ) : Condition f :=
  ⟨{(x, n)}, by simpa using compatible_self (x, n)⟩

theorem test_mono (x : Label f) : Monotone (test x) := by
  intro m n h d hd
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, realizes_mono x h⟩

theorem test_separate (x y : Label f) (hne : x ≠ y) :
    ∃ n : ℕ, ∀ p, test x n ≤ p → test y n ≤ p → False := by
  obtain ⟨n, hn⟩ := separates hne
  refine ⟨n, fun p hx hy ↦ ?_⟩
  obtain ⟨d, hd, hs⟩ := hx _ (Finset.mem_singleton_self _)
  obtain ⟨e, he, ht⟩ := hy _ (Finset.mem_singleton_self _)
  obtain ⟨u, hu, v, hv, h⟩ := p.good d hd e he
  exact hn ⟨u, hs hu, v, ht hv, h⟩

theorem test_capture (E : Set f.B) (he : κ < #E) :
    ∃ s : f.anchors, ∀ n, ∃ a ∈ E, ∃ m, test (.inr s) n ≤ test (.inl a) m := by
  obtain ⟨s, hs⟩ := captures he
  refine ⟨s, fun n ↦ ?_⟩
  obtain ⟨a, ha, m, hm⟩ := hs n
  refine ⟨a, ha, m, fun d hd ↦ ?_⟩
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, hm⟩

theorem common_extension {p q : Condition f}
    (h : ∀ d ∈ p.val, ∀ e ∈ q.val, Compatible d e) : ∃ r, p ≤ r ∧ q ≤ r := by
  classical
  have hk : ∀ d ∈ p.val ∪ q.val, ∀ e ∈ p.val ∪ q.val, Compatible d e := by
    intro d hd e he
    rcases Finset.mem_union.mp hd with hd | hd <;> rcases Finset.mem_union.mp he with he | he
    · exact p.good d hd e he
    · exact h d hd e he
    · exact compatible_symm (h e he d hd)
    · exact q.good d hd e he
  exact ⟨⟨_, hk⟩, fun d hd ↦ ⟨d, Finset.mem_union_left _ hd, Subset.rfl⟩,
    fun e he ↦ ⟨e, Finset.mem_union_right _ he, Subset.rfl⟩⟩

theorem mk_condition_le (f : Family κ μ) : #(Condition f) ≤ μ := by
  have hi := f.infinite.trans f.le
  have hm : #(Label f) ≤ μ := by
    rw [Label, mk_sum, lift_id, lift_id]
    exact (add_le_add f.mk_B.le (f.mk_anchors.trans f.le)).trans_eq
      (add_eq_self hi)
  refine (mk_le_of_injective (f := Condition.val) (fun _ _ h ↦ Condition.ext h)).trans
    ((mk_finset_le_max_aleph0 _).trans (max_le hi ?_))
  rw [Demand, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hm hi).trans_eq (mul_eq_self hi)

variable {J : Type} [Finite J]

/-- A demand with slots for ordinary branches. -/
abbrev Slot (f : Family κ μ) (n : ℕ) := (Fin n ⊕ f.anchors) × ℕ

/-- A prefix used by the family at a given level. -/
abbrev Prefix (f : Family κ μ) (t : f.I) :=
  range (fun x : f.B ↦ fun j : Iic t ↦ x.val j.val)

/-- A description shared by tuples of conditions. Distinct slots have distinct prefixes. -/
abbrev Pattern (f : Family κ μ) (J : Type) :=
  Σ n : ℕ, Σ t : f.I, (Fin n → Prefix f t) × (J → Finset (Slot f n))

/-- Substitute the selected branches for the numbered slots of a demand. -/
def decode {n : ℕ} (z : Fin n → f.B) (a : Slot f n) : Demand f :=
  (Sum.map z id a.1, a.2)

/-- The chosen slot values recover the whole tuple. -/
def Describes (p : Pattern f J) (z : Fin p.1 → f.B) (x : J → Condition f) : Prop := by
  classical
  exact Injective p.2.2.1 ∧
    (∀ i j, (p.2.2.1 i).val j = (z i).val j.val) ∧
      ∀ j, (x j).val = (p.2.2.2 j).image (decode z)

theorem mk_pattern_le (f : Family κ μ) (J : Type) [Finite J] : #(Pattern f J) ≤ κ := by
  have hI := f.mk_I
  have hω := f.infinite
  have hs {D : Type} {F : D → Type} (hd : #D ≤ κ) (hf : ∀ d, #(F d) ≤ κ) :
      #(Σ d, F d) ≤ κ := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' hd (ciSup_le' hf)).trans_eq
      (mul_eq_self hω))
  have hp {M Q : Type} [Finite M] (hq : #Q ≤ κ) : #(M → Q) ≤ κ := by
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right hq).trans (pow_le hω (lt_aleph0_of_finite M))
  apply hs (by rw [mk_nat]; exact hω)
  intro n
  apply hs hI
  intro t
  rw [mk_prod, lift_id, lift_id]
  refine (mul_le_mul' (hp (f.prefixes t)) (hp ?_)).trans_eq (mul_eq_self hω)
  refine (mk_finset_le_max_aleph0 _).trans (max_le hω ?_)
  simp only [Slot, mk_prod, mk_sum, lift_id, mk_nat]
  have hsum := (add_le_add ((lt_aleph0_of_finite (Fin n)).le.trans hω)
    f.mk_anchors).trans_eq (add_eq_self hω)
  exact (mul_le_mul' hsum hω).trans_eq (mul_eq_self hω)

private theorem exists_cut {n : ℕ} (z : Fin n → f.B) (hi : Injective z) :
    ∃ t : f.I, Injective (fun i ↦ fun j : Iic t ↦ (z i).val j.val) := by
  let D := {q : Fin n × Fin n // q.1 ≠ q.2}
  have h (q : D) : ∃ j, (z q.val.1).val j ≠ (z q.val.2).val j :=
    Function.ne_iff.mp fun he ↦ q.property (hi (Subtype.ext he))
  choose k hk using h
  obtain ⟨t, ht⟩ := (finite_range k).bddAbove
  refine ⟨t, fun i j he ↦ ?_⟩
  by_contra hne
  let q : D := ⟨(i, j), hne⟩
  exact hk q (congrFun he ⟨k q, ht (mem_range_self q)⟩)

/-- Enumerate the finitely many distinct branch labels and record a prefix
long enough to tell them apart. -/
theorem exists_pattern (x : J → Condition f) :
    ∃ p : Pattern f J, ∃ z, Describes p z x := by
  classical
  let C := ⋃ j, ((x j).val : Set (Demand f))
  let R : Set f.B := Sum.inl ⁻¹' (Prod.fst '' C)
  have hC : C.Finite := finite_iUnion (fun j ↦ (x j).val.finite_toSet)
  have hR : R.Finite := (hC.image Prod.fst).preimage Sum.inl_injective.injOn
  let _ := hR.fintype
  let n := Fintype.card R
  let e : Fin n ≃ R := (Fintype.equivFin R).symm
  let z (i : Fin n) := (e i).val
  have hi : Injective z := Subtype.val_injective.comp e.injective
  obtain ⟨t, ht⟩ := exists_cut z hi
  have h (j : J) (d : (x j).val) : ∃ a : Slot f n, decode z a = d.val := by
    rcases d with ⟨⟨b | s, m⟩, hd⟩
    · have hb : b ∈ R := ⟨(.inl b, m), mem_iUnion.mpr ⟨j, hd⟩, rfl⟩
      exact ⟨(.inl (e.symm ⟨b, hb⟩), m), by simp [decode, z]⟩
    · exact ⟨(.inr s, m), rfl⟩
  choose a ha using h
  let F (j : J) := (x j).val.attach.image (a j)
  let prefixes (i : Fin n) : Prefix f t := ⟨_, mem_range_self (z i)⟩
  refine ⟨⟨n, t, prefixes, F⟩, z, ?_, fun _ _ ↦ rfl, fun j ↦ ?_⟩
  · exact fun _ _ he ↦ ht (congrArg Subtype.val he)
  change (x j).val = (F j).image (decode z)
  ext d
  simp only [F, Finset.image_image, Function.comp_def, Finset.mem_image, ha]
  exact ⟨fun hd ↦ ⟨⟨d, hd⟩, Finset.mem_attach _ _, rfl⟩, fun ⟨u, _, he⟩ ↦ he ▸ u.property⟩

omit [Finite J] in
theorem Describes.unique {p : Pattern f J} {z : Fin p.1 → f.B} {x y : J → Condition f}
    (hx : Describes p z x) (hy : Describes p z y) : x = y :=
  funext fun j ↦ Condition.ext ((hx.2.2 j).trans (hy.2.2 j).symm)

assert_standard_axioms exists_pattern
assert_standard_axioms test_capture
assert_standard_axioms test_separate

end TopologyByExample.Cardinals.Layers.Branches

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerSingularMerge
section _Consolidated_003

/-!
# Combining tuples of branch conditions

Among enough tuples of conditions, find a large family
with the same description. Demands at different branch slots retain the
compatibility they already have within each tuple, because the description
fixes the first splitting coordinates between those slots. For demands in
the same slot use the simultaneous high splits of the branch family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}} {f : Family κ μ}
  {J : Type} {p : Pattern f J} {x y : J → Condition f}
  {z w : Fin p.1 → f.B}

/-- The first split between different slots stays at the same coordinate
when replacing the second tuple by another with the same description. -/
private theorem high_cross (hx : Describes p z x) (hy : Describes p w y)
    {i k : Fin p.1} (hne : i ≠ k) {n : ℕ}
    (h : High f.color n (z i).val (z k).val) :
    High f.color n (z i).val (w k).val := by
  intro a ha hd
  have he (j : f.I) (hj : j ≤ p.2.1) : (z k).val j = (w k).val j :=
    (hx.2.1 k ⟨j, hj⟩).symm.trans (hy.2.1 k ⟨j, hj⟩)
  have hle : a ≤ p.2.1 := by
    by_contra! hgt
    apply hne
    apply hx.1
    apply Subtype.ext
    funext j
    rw [hx.2.1 i j, hy.2.1 k j]
    exact ha _ (j.property.trans_lt hgt)
  apply h a
  · exact fun j hj ↦ (ha j hj).trans (he j (hj.le.trans hle)).symm
  · rwa [he a hle]

private theorem compatible_decode (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val)
    (j : J) (a : Slot f p.1) (ha : a ∈ p.2.2.2 j)
    (b : Slot f p.1) (hb : b ∈ p.2.2.2 j) :
    Compatible (decode z a) (decode w b) := by
  classical
  have own {u : J → Condition f} {v : Fin p.1 → f.B} (hu : Describes p v u) :
      Compatible (decode v a) (decode v b) := by
    apply (u j).good
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ ha
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ hb
  rcases a with ⟨i | s, m⟩
  · rcases b with ⟨k | t, n⟩
    · apply compatible_branch.mpr
      by_cases he : i = k
      · subst k
        exact fun l h₁ h₂ ↦ (max_le (hN j _ ha) (hN j _ hb)).trans (hh i l h₁ h₂)
      exact high_cross hx hy he (compatible_branch.mp (own hx))
    · exact own hx
  · exact own hy

/-- A fixed description and high same-slot splits suffice for a common extension. -/
private theorem merge_described (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val) :
    ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  classical
  intro j
  apply common_extension
  rw [hx.2.2 j, hy.2.2 j]
  intro d hd e he
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hd
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp he
  exact compatible_decode hx hy hN hh j a ha b hb

private theorem many_same_pattern [Finite J] {E : Set (J → Condition f)} (hE : κ < #E) :
    ∃ p : Pattern f J, κ < #{x ∈ E | ∃ z, Describes p z x} := by
  let family (p : Pattern f J) := {x ∈ E | ∃ z, Describes p z x}
  have hcov : E ⊆ ⋃ p, family p :=
    fun x hx ↦ by
      obtain ⟨p, z, hz⟩ := exists_pattern x
      exact mem_iUnion.mpr ⟨p, hx, z, hz⟩
  by_contra! h
  exact hE.not_ge ((mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' (mk_pattern_le _ _) (ciSup_le' h)).trans_eq (mul_eq_self f.infinite))))

/-- Every finite power of the partial order has cellularity at most κ. -/
theorem merge (f : Family κ μ) {J : Type} [Finite J] (E : Set (J → Condition f)) (hE : κ < #E) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  obtain ⟨p, hp⟩ := many_same_pattern hE
  let M : Set (Slot f p.1) := ⋃ j, (p.2.2.2 j : Set (Slot f p.1))
  have hm : M.Finite := finite_iUnion fun j ↦ (p.2.2.2 j).finite_toSet
  obtain ⟨N, hn⟩ := (hm.image Prod.snd).bddAbove
  have hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N :=
    fun j a ha ↦ hn ⟨a, mem_iUnion.mpr ⟨j, ha⟩, rfl⟩
  let D := {x ∈ E | ∃ z, Describes p z x}
  choose g hg using fun x : D ↦ x.property.2
  have hgi : Injective g := by
    intro a b he
    have hb := hg b
    rw [← he] at hb
    exact Subtype.ext ((hg a).unique hb)
  have hr : κ < #(range g) := hp.trans_eq (mk_range_eq _ hgi).symm
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, h⟩ := f.rich _ hr N
  exact ⟨x.val, x.property.1, y.val, y.property.1,
    fun he ↦ hne (congrArg g (Subtype.ext he)), merge_described (hg x) (hg y) hN h⟩

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family κ μ) : Scheme κ μ where
  countable_le := f.infinite
  le := f.le
  A := f.B
  S := f.anchors
  P := Condition f
  bot := emptyCondition f
  least := emptyCondition_le
  test := test
  mono := test_mono
  separate := test_separate
  capture := test_capture
  merge := merge f
  mk_A := f.mk_B
  mk_S := f.mk_anchors
  mk_P := mk_condition_le _

assert_standard_axioms scheme

end TopologyByExample.Cardinals.Layers.Branches

end
end _Consolidated_003
