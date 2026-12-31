/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A closed, at most two-to-one map on a space with a point-countable weak base

Two sheets over a Cantor square have a common part consisting of the original
square and countably many copies. The copies force ordinary neighborhoods on
the original square. Each sheet also carries isolated points along rows, with
the roles of coordinates exchanged on the second sheet. We identify the
common parts. The map is closed because the weak neighborhoods at the copies
are independent of the sheet.

The spaces here are not T₁. No separation assumption occurs in the catalogue
statement.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.WeakSheets

open SpmAndArxivSurveys

/-- Binary sequences. -/
public abbrev K := ℕ → Bool

/-- Points of the Cantor square. -/
public abbrev P := K × K

/-- Truncation at length `n`, extending by zeroes. -/
@[expose] public def cut (n : ℕ) (a : K) : K := fun i ↦ if i < n then a i else false

/-- Truncation in both coordinates. -/
@[expose] public def box (n : ℕ) (p : P) : P := (cut n p.1, cut n p.2)

/-- Nested truncations. -/
public theorem cut_le {m n : ℕ} (h : m ≤ n) (a : K) :
    cut m (cut n a) = cut m a := by
  funext i
  by_cases hi : i < m
  · simp [cut, hi, hi.trans_le h]
  · simp [cut, hi]

/-- Nested truncations on pairs. -/
public theorem box_le {m n : ℕ} (h : m ≤ n) (p : P) :
    box m (box n p) = box m p := by simp only [box, cut_le h]

/-- Equality of longer prefixes gives equality of shorter prefixes. -/
public theorem cut_congr {m n : ℕ} (h : m ≤ n) {a b : K} (e : cut n a = cut n b) :
    cut m a = cut m b := by rw [← cut_le h a, e, cut_le h]

/-- Equality of longer prefixes on pairs gives equality of shorter ones. -/
public theorem box_congr {m n : ℕ} (h : m ≤ n) {p q : P} (e : box n p = box n q) :
    box m p = box m q := by rw [← box_le h p, e, box_le h]

/-- Finite truncations form a countable set. -/
public theorem cut_countable (n : ℕ) : (range (cut n)).Countable := by
  let w (s : Fin n → Bool) : K := fun i ↦ if h : i < n then s ⟨i, h⟩ else false
  apply (countable_range w).mono
  rintro _ ⟨a, rfl⟩
  refine ⟨fun i ↦ a i, ?_⟩
  funext i
  by_cases hi : i < n <;> simp [cut, w, hi]

/-- Finite truncations of pairs form a countable set. -/
public theorem box_countable (n : ℕ) : (range (box n)).Countable :=
  ((cut_countable n).prod (cut_countable n)).mono <| by
    rintro _ ⟨p, rfl⟩
    exact ⟨mem_range_self _, mem_range_self _⟩

/-- Row of a point in a given sheet. -/
@[expose] public def row (d : Bool) (p : P) : K := if d then p.2 else p.1

/-- Column of a point in a given sheet. -/
@[expose] public def col (d : Bool) (p : P) : K := if d then p.1 else p.2

/-- Weak closeness on the original square implies ordinary closeness. -/
public theorem row_box {d : Bool} {n : ℕ} {p q : P}
    (h : row d q = row d p) (e : cut n (col d q) = cut n (col d p)) : box n q = box n p := by
  cases d <;> simp [row, col] at h e <;> simp [box, h, e]

/-- One sheet. -/
public inductive Sheet where
  /-- The original square. -/
  | base (p : P)
  /-- A copy of the square. -/
  | layer (k : ℕ) (p : P)
  /-- An isolated point attached to a row. -/
  | tag (a : K) (m : ℕ) (b : K)

/-- The target of the identification. -/
public inductive Y where
  /-- The original square. -/
  | base (p : P)
  /-- A copy of the square. -/
  | layer (k : ℕ) (p : P)
  /-- An isolated point attached to a row of sheet `d`. -/
  | tag (d : Bool) (a : K) (m : ℕ) (b : K)

/-- The source of the identification. -/
@[expose] public def X := Bool × Sheet

/-- The map on one sheet. -/
@[expose] public def lift (d : Bool) : Sheet → Y
  | .base p => .base p
  | .layer k p => .layer k p
  | .tag a m b => .tag d a m b

/-- Identify the original and copied squares. -/
@[expose] public def proj (x : X) : Y := lift x.1 x.2

/-- The weak neighborhoods on a sheet. -/
@[expose] public def near (d : Bool) (n : ℕ) : Sheet → Set Sheet
  | .base p => {q | match q with
    | .base z => row d z = row d p ∧ cut n (col d z) = cut n (col d p)
    | .layer m z => n ≤ m ∧ row d z = row d p ∧ cut n (col d z) = cut n (col d p)
    | .tag a m b => n ≤ m ∧ a = row d p ∧ cut n b = cut n (col d p)}
  | .layer k p => {q | match q with
    | .base z => box n z = box n p
    | .layer m z => (m = k ∨ (k < m ∧ n ≤ m)) ∧ box n z = box n p
    | .tag .. => False}
  | .tag a m b => {.tag a m b}

private theorem refl (d : Bool) (n : ℕ) (x : Sheet) : x ∈ near d n x := by
  cases x
  · exact ⟨rfl, rfl⟩
  · exact ⟨Or.inl rfl, rfl⟩
  · exact rfl

/-- The weak neighborhoods decrease with the index. -/
public theorem near_le {m n : ℕ} (h : m ≤ n) (d : Bool) (x : Sheet) :
    near d n x ⊆ near d m x := by
  intro z hz
  cases x with
  | tag a m b => exact hz
  | base p =>
    cases z with
    | base q => exact ⟨hz.1, cut_congr h hz.2⟩
    | layer l q => exact ⟨h.trans hz.1, hz.2.1, cut_congr h hz.2.2⟩
    | tag a l b => exact ⟨h.trans hz.1, hz.2.1, cut_congr h hz.2.2⟩
  | layer k p =>
    cases z with
    | base q => exact box_congr h hz
    | layer l q =>
      exact ⟨hz.1.imp_right (fun e ↦ ⟨e.1, h.trans e.2⟩), box_congr h hz.2⟩
    | tag a m b => exact hz


/-- Neighborhoods in the disjoint sum. -/
public def band (x : X) (n : ℕ) : Set X :=
  {z | z.1 = x.1 ∧ z.2 ∈ near x.1 n x.2}

private theorem band_le (x : X) {m n : ℕ} (h : m ≤ n) : band x n ⊆ band x m :=
  fun _ hy ↦ ⟨hy.1, near_le h _ _ hy.2⟩

/-- Topology defined by the weak neighborhoods. -/
public instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ n, band x n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((band_le x (le_max_left _ _)).trans hm)
      ((band_le x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hs U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- The neighborhoods form a weak base. -/
public theorem weak : IsWeakBase fun x ↦ range (band x) := by
  refine ⟨fun x ↦ ⟨range_nonempty _, ?_, ?_⟩, fun U ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨rfl, refl _ _ _⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (f := band x) (max m n),
      subset_inter (band_le x (le_max_left _ _)) (band_le x (le_max_right _ _))⟩
  · change (∀ x ∈ U, ∃ n, band x n ⊆ U) ↔ _
    simp

private theorem eq_base {d : Bool} {p q : P} {z : Sheet} {n : ℕ}
    (hp : z ∈ near d n (.base p)) (hq : z ∈ near d n (.base q)) :
    band (d, .base p) n = band (d, .base q) n := by
  have he : row d p = row d q ∧ cut n (col d p) = cut n (col d q) := by
    cases z with
    | base r => exact ⟨hp.1.symm.trans hq.1, hp.2.symm.trans hq.2⟩
    | layer k r => exact ⟨hp.2.1.symm.trans hq.2.1, hp.2.2.symm.trans hq.2.2⟩
    | tag a k b => exact ⟨hp.2.1.symm.trans hq.2.1, hp.2.2.symm.trans hq.2.2⟩
  ext y
  simp only [band, mem_ofPred_eq]
  cases y.2 <;> simp [near, he.1, he.2]

private theorem eq_layer (d : Bool) (n k : ℕ) (p : P) :
    band (d, .layer k (box n p)) n = band (d, .layer k p) n := by
  ext y
  simp only [band, mem_ofPred_eq]
  cases y.2 <;> simp [near, box_le le_rfl]

/-- The weak base is point-countable. -/
public theorem pc : IsPointCountableSet (⋃ x : X, range (band x)) := by
  intro y
  let A (n : ℕ) := {U : Set X | ∃ p : P, U = band (y.1, .base p) n ∧ y ∈ U}
  have ha (n : ℕ) : (A n).Countable := by
    apply Set.Subsingleton.countable
    rintro _ ⟨p, rfl, hp⟩ _ ⟨q, rfl, hq⟩
    exact eq_base (z := y.2) hp.2 hq.2
  let L (n k : ℕ) := (fun p : P ↦ band (y.1, .layer k p) n) '' range (box n)
  have hl (n k : ℕ) : (L n k).Countable := (box_countable n).image _
  refine (((countable_iUnion ha).union
    (countable_iUnion fun n ↦ countable_iUnion (hl n))).insert {y}).mono ?_
  rintro _ ⟨h, hy⟩
  obtain ⟨⟨d, s⟩, n, rfl⟩ := mem_iUnion.mp h
  have hd : y.1 = d := hy.1
  subst d
  cases s with
  | base p => exact Or.inr (Or.inl (mem_iUnion.mpr ⟨n, p, rfl, hy⟩))
  | layer k p =>
    exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨n, k, _, mem_range_self p, eq_layer _ _ _ _⟩))
  | tag a m b =>
    left
    have he : y.2 = .tag a m b := hy.2
    ext z
    change (z.1 = y.1 ∧ z.2 = .tag a m b) ↔ z = y
    rw [← he]
    exact ⟨fun h ↦ Prod.ext h.1 h.2, by rintro rfl; exact ⟨rfl, rfl⟩⟩


/-- The quotient topology on the target. -/
public instance : TopologicalSpace Y := TopologicalSpace.coinduced proj inferInstance

/-- Explicit openness test. -/
public theorem test (U : Set Y) : IsOpen U ↔
    ∀ d x, lift d x ∈ U → ∃ n, ∀ z ∈ near d n x, lift d z ∈ U := by
  constructor
  · intro h d x hx
    obtain ⟨n, hn⟩ := h (d, x) hx
    exact ⟨n, fun z hz ↦ hn (show (d, z) ∈ band (d, x) n from ⟨rfl, hz⟩)⟩
  · rintro h ⟨d, x⟩ hx
    obtain ⟨n, hn⟩ := h d x hx
    refine ⟨n, ?_⟩
    rintro ⟨e, z⟩ hz
    have he : e = d := hz.1
    subst e
    exact hn z hz.2

/-- The identification is continuous. -/
public theorem cont : Continuous proj := ⟨fun _ h ↦ h⟩

/-- The identification is onto. -/
public theorem onto : Function.Surjective proj := by
  rintro (p | ⟨k, p⟩ | ⟨d, a, m, b⟩)
  · exact ⟨(false, .base p), rfl⟩
  · exact ⟨(false, .layer k p), rfl⟩
  · exact ⟨(d, .tag a m b), rfl⟩

/-- Fibres have at most two members. -/
public theorem finite (y : Y) : (proj ⁻¹' {y}).Finite := by
  have hi : InjOn (fun x : X ↦ x.1) (proj ⁻¹' {y}) := by
    rintro ⟨d, s⟩ hs ⟨e, t⟩ ht h
    have de : d = e := h
    subst e
    have eq : lift d s = lift d t := (show lift d s = y from hs).trans
      (show lift d t = y from ht).symm
    cases s <;> cases t <;> simp_all [lift] <;> rfl
  exact Finite.of_finite_image (toFinite _) hi

private theorem both (C : Set X) (h : IsClosed C) (s : Sheet)
    (hs : ∀ d : Bool, (d, s) ∉ C) :
    ∃ n, ∀ (d : Bool) z, z ∈ near d n s → (d, z) ∉ C := by
  choose m hm using fun d : Bool ↦ h.isOpen_compl (d, s) (hs d)
  refine ⟨max (m false) (m true), fun d z hz ↦ hm d ?_⟩
  exact ⟨rfl, near_le (show m d ≤ _ by cases d <;> simp) _ _ hz⟩

private theorem free_base {C : Set X} {p : P}
    (h : ∀ d : Bool, (d, .base p) ∉ C) : Y.base p ∉ proj '' C := by
  rintro ⟨⟨d, s⟩, hs, e⟩
  change lift d s = .base p at e
  cases s <;> simp only [lift, reduceCtorEq, Y.base.injEq] at e
  subst_vars
  exact h _ hs

private theorem free_layer {C : Set X} {k : ℕ} {p : P}
    (h : ∀ d : Bool, (d, .layer k p) ∉ C) : Y.layer k p ∉ proj '' C := by
  rintro ⟨⟨d, s⟩, hs, e⟩
  change lift d s = .layer k p at e
  cases s <;> simp only [lift, reduceCtorEq, Y.layer.injEq] at e
  obtain ⟨rfl, rfl⟩ := e
  exact h _ hs

private theorem free_tag {C : Set X} {d : Bool} {a b : K} {m : ℕ}
    (h : (d, .tag a m b) ∉ C) : Y.tag d a m b ∉ proj '' C := by
  rintro ⟨⟨e, s⟩, hs, he⟩
  change lift e s = .tag d a m b at he
  cases s <;> simp only [lift, reduceCtorEq, Y.tag.injEq] at he
  obtain ⟨rfl, rfl, rfl, rfl⟩ := he
  exact h hs

/-- The identification is closed. -/
public theorem closed : IsClosedMap proj := by
  intro C hc
  apply isOpen_compl_iff.mp
  rw [test]
  intro d s hs
  cases s with
  | tag a k b =>
    refine ⟨0, fun z hz ↦ ?_⟩
    exact (show z = .tag a k b from hz).symm ▸ hs
  | layer k p =>
    obtain ⟨n, hn⟩ := both C hc (.layer k p) (fun e he ↦ hs ⟨(e, _), he, rfl⟩)
    refine ⟨n, fun z hz ↦ ?_⟩
    cases z with
    | base q => exact free_base fun e ↦ hn e _ hz
    | layer m q => exact free_layer fun e ↦ hn e _ hz
    | tag a m b => exact False.elim hz
  | base p =>
    obtain ⟨k, hk⟩ := both C hc (.base p) (fun e he ↦ hs ⟨(e, _), he, rfl⟩)
    obtain ⟨n, hn⟩ := both C hc (.layer k p) (fun e ↦ hk e _ ⟨le_rfl, rfl, rfl⟩)
    let l := max (k + 1) n
    have kl : k < l := Nat.lt_of_succ_le (le_max_left _ _)
    have nl : n ≤ l := le_max_right _ _
    refine ⟨l, fun z hz ↦ ?_⟩
    cases z with
    | base q => exact free_base fun e ↦ hn e _ (box_congr nl (row_box hz.1 hz.2))
    | layer m q =>
      exact free_layer fun e ↦ hn e _ ⟨Or.inr ⟨kl.trans_le hz.1, nl.trans hz.1⟩,
        box_congr nl (row_box hz.2.1 hz.2.2)⟩
    | tag a m b => exact free_tag (hk d _ (near_le kl.le d _ hz))

end TopologyByExample.OpenProblems.Resolved.WeakSheets
