/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Data.Int.Interval
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.Interval.Set.Basic

/-!
# Gadgets: digit-defined open sets of reals with independent translates

Vocabulary for the necessity direction of TBE-OP-1003 (every null-additive set of reals is
box-null). A *gadget* describes two consecutive mixed-radix digit slots: an index slot of radix
`R`, followed by a slot of radix `W = G * S` whose digit is a buffer digit (radix `G`) followed by
a digit of radix `S = ∏ q < R, p q`, the moduli `p q` being pairwise coprime. A cell index
`e : ℤ` has index digit `idx e = ⌊e / W⌋ mod R`; the predicate `PU` (resp. the shrunk predicate
`PV`) asks that the residue of `e` modulo `p (idx e)` be below `f (idx e)` (resp. lie in
`[1, f (idx e))`). A *gadget sequence* chains gadgets along a mixed-radix expansion of the reals:
gadget `j` reads slots `j` and `j + 1`. Its open sets `U j` are unions of open cells of width
`w j = 1 / M (j + 2)`, and `nullSet` is their upper limit.

The construction is our adaptation, to the reals, of the scheme of S. Shelah, *Every null-additive
set is meager-additive* (Israel J. Math. 89 (1995); arXiv:math/9406228), Lemma 10, where an
obstruction set with independent translates is built from disjoint blocks of binary digits. In
the reals translations carry, which T. Weiss, *Addendum* (Bull. Pol. Acad. Sci. Math. 62 (2014))
handles with prime radices; the gadgets here (moduli inside one slot, a buffer digit and a shrunk
predicate) are our own variant of that idea.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- Data of one gadget: an index radix `R`, a buffer radix `G`, pairwise coprime moduli `p q`
and thresholds `1 ≤ f q ≤ p q` for `q < R`. -/
structure Gadget where
  /-- The radix of the index slot. -/
  R : ℕ
  /-- The radix of the buffer digit. -/
  G : ℕ
  /-- The moduli. -/
  p : ℕ → ℕ
  /-- The thresholds. -/
  f : ℕ → ℕ
  R_pos : 0 < R
  G_pos : 0 < G
  p_pos : ∀ q < R, 0 < p q
  p_coprime : ∀ q < R, ∀ q' < R, q ≠ q' → Nat.Coprime (p q) (p q')
  f_pos : ∀ q < R, 1 ≤ f q
  f_le : ∀ q < R, f q ≤ p q

namespace Gadget

variable (g : Gadget)

/-- The product of the moduli. -/
def S : ℕ := ∏ q ∈ Finset.range g.R, g.p q

/-- The radix of the second slot: a buffer digit followed by a digit of radix `S`. -/
def W : ℕ := g.G * g.S

/-- The number of cells in one period. -/
def Q : ℕ := g.R * g.W

/-- The index digit of a cell index. -/
def idx (e : ℤ) : ℕ := ((e / (g.W : ℤ)) % (g.R : ℤ)).toNat

/-- The predicate defining the open set of the gadget. -/
def PU (e : ℤ) : Prop := e % (g.p (g.idx e) : ℤ) < g.f (g.idx e)

/-- The shrunk predicate: it implies `PU e` and `PU (e - 1)`. -/
def PV (e : ℤ) : Prop :=
  1 ≤ e % (g.p (g.idx e) : ℤ) ∧ e % (g.p (g.idx e) : ℤ) < g.f (g.idx e)

instance : DecidablePred g.PU := fun e => by unfold PU; infer_instance

instance : DecidablePred g.PV := fun e => by unfold PV; infer_instance

end Gadget

/-- The union of the half-open cells `[c w, (c + 1) w)` over the integers `c` with `P c`. -/
def cellSet (w : ℝ) (P : ℤ → Prop) : Set ℝ := ⋃ (c : ℤ) (_ : P c), Ico (c * w) ((c + 1) * w)

/-- A sequence of gadgets along a mixed-radix expansion: the index radix of gadget `j + 1` is the
second radix of gadget `j`, the per-cell probabilities are at least `2⁻⁽ʲ⁺²⁾`, the densities at
most `2⁻ʲ`, and the buffer radix is at least `(j + 1)` times the index radix. -/
structure GadgetSeq where
  /-- The gadgets. -/
  gad : ℕ → Gadget
  chain : ∀ j, (gad (j + 1)).R = (gad j).W
  hε : ∀ j, ∀ q < (gad j).R, (1 / 2 : ℝ) ^ (j + 2) * (gad j).p q ≤ ((gad j).f q : ℝ) - 1
  hδ : ∀ j, ∀ q < (gad j).R, ((gad j).f q : ℝ) ≤ (1 / 2 : ℝ) ^ j * (gad j).p q
  hbuf : ∀ j, (j + 1) * (gad j).R ≤ (gad j).G

namespace GadgetSeq

variable (s : GadgetSeq)

/-- The radix of slot `j`. -/
def ρ (j : ℕ) : ℕ := (s.gad j).R

/-- The product of the first `j` radices. -/
def M (j : ℕ) : ℕ := ∏ i ∈ Finset.range j, s.ρ i

/-- The width of the cells of gadget `j`. -/
noncomputable def w (j : ℕ) : ℝ := ((s.M (j + 2) : ℕ) : ℝ)⁻¹

/-- The index digit of a real at gadget `j` (its digit in slot `j`). -/
noncomputable def dig (j : ℕ) (x : ℝ) : ℕ := (s.gad j).idx ⌊x / s.w j⌋

/-- The open set of gadget `j`. -/
noncomputable def U (j : ℕ) : Set ℝ :=
  ⋃ (c : ℤ) (_ : (s.gad j).PU c), Ioo (c * s.w j) ((c + 1) * s.w j)

/-- The upper limit of the open sets `U j`. -/
noncomputable def nullSet : Set ℝ := ⋂ m : ℕ, ⋃ (j : ℕ) (_ : m ≤ j), s.U j

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
