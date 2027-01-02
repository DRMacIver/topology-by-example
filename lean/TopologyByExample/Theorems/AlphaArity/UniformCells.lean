/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectors
public import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Continuum many copies of a matrix on one countable set

Tag each cell of a matrix by an initial segment of a binary branch.
Distinct branches give copies meeting only finitely. If the tags in a
sequence have bitwise limit b, then for any other branch w the sequence
eventually misses the copy on w except for finitely many possible cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix Crossed

/-- Branches are binary sequences, represented by their sets of ones. -/
abbrev Branch := Set ℕ

/-- The common countable set of points, including the origin. -/
abbrev Cell := D × Finset ℕ

/-- The origin, the only point which will be nonisolated. -/
def origin : Cell := ((0, 0), ∅)

/-- The copy of the matrix on a branch. -/
noncomputable def pack (b : Branch) (d : D) : Cell := by
  classical
  exact (d, (Finset.range (Nat.pair d.1 d.2)).filter (· ∈ b))

/-- Projection to the matrix recovers the untagged cell. -/
theorem unpack (b : Branch) (d : D) : (pack b d).1 = d := rfl

/-- Each copy of the matrix is injective. -/
theorem injective (b : Branch) : Injective (pack b) :=
  LeftInverse.injective (unpack b)

/-- All copies of the matrix share the origin. -/
theorem pack_zero (b : Branch) : pack b (0, 0) = origin := by
  simp [pack, origin, show Nat.pair 0 0 = 0 from rfl]

/-- The visible bits are precisely those below the pairing index. -/
theorem bit {n : ℕ} {d : D} {b : Branch} :
    n ∈ (pack b d).2 ↔ n < Nat.pair d.1 d.2 ∧ n ∈ b := by
  simp [pack]

/-- A neighbourhood restriction, with equality always allowed. -/
def Near (x y : Cell) (A : Set Cell) : Prop :=
  y = x ∨ (x = origin ∧ y ∉ A)

/-- Singleton requests pass automatically to finite requests. -/
theorem finite_near {I : Type*} {l : Filter I} {x : Cell} {u : I → Cell}
    (hs : ∀ d, ∀ᶠ n in l, Near x (u n) {d}) {A : Set Cell} (ha : A.Finite) :
    ∀ᶠ n in l, Near x (u n) A := by
  refine ((hs origin).and (ha.eventually_all.mpr fun d _ ↦ hs d)).mono fun n h ↦ ?_
  by_cases he : u n = x
  · exact .inl he
  exact .inr ⟨(h.1.resolve_left he).1, fun hu ↦ ((h.2 _ hu).resolve_left he).2 rfl⟩

private theorem finite_prefix (n : ℕ) : {d : D | Nat.pair d.1 d.2 ≤ n}.Finite := by
  refine ((finite_Iic n).image Nat.unpair).subset fun d hd ↦ ?_
  exact ⟨_, hd, Nat.unpair_pair _ _⟩

/-- On a branch different from the limiting one, every restriction is
eventually met. -/
theorem other_branch {x : Cell} {u : ℕ → Cell} {b w : Branch}
    (hs : ∀ d, ∀ᶠ n in atTop, Near x (u n) {d})
    (hb : ∀ i, ∀ᶠ n in atTop, (i ∈ (u n).2 ↔ i ∈ b))
    (hw : w ≠ b) (P : Set D) : ∀ᶠ n in atTop, Near x (u n) (pack w '' P) := by
  obtain ⟨i, hi⟩ := not_forall.mp (mt Set.ext hw)
  refine ((finite_near hs ((finite_prefix i).image (pack w))).and (hb i)).mono fun n h ↦ ?_
  refine h.1.imp_right fun hz ↦ ⟨hz.1, ?_⟩
  rintro ⟨d, -, he⟩
  have hlt : i < Nat.pair d.1 d.2 :=
    lt_of_not_ge fun hle ↦ hz.2 ⟨d, hle, he⟩
  exact hi ((and_iff_right hlt).symm.trans (bit.symm.trans (by rw [he]; exact h.2)))

/-- Standard rows eventually avoid every forbidden support, apart from
the origin itself. -/
theorem on_row {P : Set D} (hp : RowFinite P) (b w : Branch) (n : ℕ) :
    ∀ᶠ m in atTop, Near origin (pack b (n, m)) (pack w '' P) := by
  have he : ∀ᶠ m in atTop, (n, m) ∉ P := by
    rw [← Nat.cofinite_eq_atTop]
    exact (((hp n).preimage (Prod.mk_right_injective n).injOn).subset
      (show {m | (n, m) ∈ P} ⊆ Prod.mk n ⁻¹' (row n ∩ P) from fun _ h ↦
        ⟨rfl, h⟩)).eventually_cofinite_notMem
  exact he.mono fun m h ↦ .inr ⟨rfl, by
    rintro ⟨d, hd, he⟩
    exact h ((show d = (n, m) from congrArg Prod.fst he) ▸ hd)⟩

/-- Every predicate is eventually equal to its truth value in an ultrafilter. -/
theorem decides (U : Ultrafilter D) (p : D → Prop) :
    ∀ᶠ d in (U : Filter D), (p d ↔ ∀ᶠ x in (U : Filter D), p x) := by
  by_cases h : ∀ᶠ x in (U : Filter D), p x
  · exact h.mono fun _ hd ↦ iff_of_true hd h
  exact (Ultrafilter.eventually_not.mpr h).mono fun _ hd ↦ iff_of_false hd h

/-! ## Simultaneous diagonal requests

An ultrafilter limiting the candidates fixes one branch at each coordinate.
Supports on this branch can obstruct convergence for at most one answer.
The problem of selecting a diagonal can thus be encoded by one datum per
coordinate, regardless of how many different rules are in the product.
-/

/-- Questions and answers both range over continuum many possibilities.
A rule specifies which answers are permitted to each question. -/
abbrev Rule := Branch → Branch → Prop

/-- A single rule allows an answer to each question. -/
def Total (R : Rule) : Prop := ∀ b, ∃ t, R b t

/-- For every choice of questions, one answer works for all the rules. -/
def Compatible {J : Type} (S : J → Rule) : Prop :=
  ∀ b : J → Branch, ∃ t, ∀ j, S j (b j) t

/-- One support together with the answer and colour of its stage. -/
structure Record where
  /-- A set of cells of the untagged matrix. -/
  support : Set D
  /-- Only rules permitting this answer can ignore the support. -/
  answer : Branch
  /-- Used to combine selections that need only give accumulation. -/
  colour : ℕ

/-- A single coordinate of a matrix of candidates, including the limit
of the tags along the chosen ultrafilter. -/
structure Datum where
  /-- The desired limit in this coordinate. -/
  target : Cell
  /-- The candidate cells in this coordinate. -/
  cells : D → Cell
  /-- The branch determined by the bitwise limits. -/
  branch : Branch
  /-- There may be one answer whose supports are ignored in this coordinate. -/
  exception : Option Branch

/-- An earlier restriction on the chosen branch. -/
def Request (q : Datum) (r : Record) (d : D) : Prop :=
  q.exception ≠ some r.answer → Near q.target (q.cells d) (pack q.branch '' r.support)

/-- A candidate array feasible for the given records. The ultrafilter
supplies simultaneous finite satisfiability of the constraints. -/
def Possible (M : Set Record) (A : Set Datum) : Prop :=
  ∃ U : Ultrafilter D, (∀ n, ∀ᶠ d in (U : Filter D), n ≤ d.1) ∧
    ∀ q ∈ A, (∀ c, ∀ᶠ d in (U : Filter D), Near q.target (q.cells d) {c}) ∧
      (∀ i, ∀ᶠ d in (U : Filter D), (i ∈ (q.cells d).2 ↔ i ∈ q.branch)) ∧
      (∀ r ∈ M, ∀ᶠ d in (U : Filter D), Request q r d)

/-- The singleton and bit conditions along a selection. -/
def Stable (q : Datum) (v : ℕ → D) : Prop :=
  (∀ c, ∀ᶠ n in atTop, Near q.target (q.cells (v n)) {c}) ∧
    (∀ i, ∀ᶠ n in atTop, (i ∈ (q.cells (v n)).2 ↔ i ∈ q.branch))

/-- Meet every restriction eventually except possibly those with
both the prescribed answer and the prescribed colour. -/
def Selects (M : Set Record) (A : Set Datum) (t : Branch) (a : ℕ) : Prop :=
  ∃ v : ℕ → D, StrictMono (fun n ↦ (v n).1) ∧
    ∀ q ∈ A, Stable q v ∧ ∀ r ∈ M, (r.colour ≠ a ∨ r.answer ≠ t) →
      ∀ᶠ n in atTop, Request q r (v n)

/-- After installing the records in B, later supports must meet each member
of M and B only finitely. A selection valid here remains valid at the end. -/
def extensions (M B : Set Record) : Set Record :=
  M ∪ B ∪ {r | RowFinite r.support ∧ ∀ s ∈ M ∪ B, (s.support ∩ r.support).Finite}

/-- The requirements of the transfinite construction. -/
structure Complete (M : Set Record) : Prop where
  /-- Every support is row-finite. -/
  rows : ∀ r ∈ M, RowFinite r.support
  /-- Distinct answers have almost disjoint supports. -/
  ad : ∀ r ∈ M, ∀ s ∈ M, r.answer ≠ s.answer → (r.support ∩ s.support).Finite
  /-- The supports meet every infinite row-finite set infinitely somewhere. -/
  maximal : ∀ P, RowFinite P → (∀ r ∈ M, (r.support ∩ P).Finite) → P.Finite
  /-- The simultaneous diagonal property at all sizes below the continuum. -/
  select : ∀ (A : Set Datum), #A < 𝔠 → Possible M A → ∀ t a, Selects M A t a

variable {M N : Set Record} {A : Set Datum} {t : Branch} {a : ℕ}

/-- An array feasible at the end was feasible earlier. -/
theorem Possible.restrict (h : Possible N A) (hm : M ⊆ N) : Possible M A := by
  obtain ⟨U, hu, hh⟩ := h
  exact ⟨U, hu, fun q hq ↦ ⟨(hh q hq).1, (hh q hq).2.1,
    fun r hr ↦ (hh q hq).2.2 r (hm hr)⟩⟩

/-- A selection made against a larger family of records suffices. -/
theorem Selects.restrict (h : Selects N A t a) (hm : M ⊆ N) : Selects M A t a := by
  obtain ⟨v, hv, hh⟩ := h
  exact ⟨v, hv, fun q hq ↦ ⟨(hh q hq).1, fun r hr ↦ (hh q hq).2 r (hm hr)⟩⟩

end TopologyByExample.Alpha.Arity.Uniform
