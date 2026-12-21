/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Order
public import TopologyByExample.Spaces.WindowCone.Cone
public import Mathlib.Order.Completion
public import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Data.Rat.Encodable

/-!
# Open rational blocks in a completed lexicographic order

Replace every label by a copy of the rationals and complete the order.
The open convex hulls of the copies are disjoint and second countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.WindowCone

/-- Put one copy of the rationals at each label. -/
abbrev Row := Label ×ₗ ℚ

/-- The complete linear order of cuts, including both endpoints. -/
def Line := DedekindCut Row

instance : CompleteLinearOrder Line := inferInstanceAs (CompleteLinearOrder (DedekindCut Row))

instance : DenselyOrdered Line := inferInstanceAs (DenselyOrdered (DedekindCut Row))

instance : TopologicalSpace Line := Preorder.topology Line

instance : OrderTopology Line := ⟨rfl⟩

/-- The principal cut at a given label and rational coordinate. -/
def point (a : Label) (q : ℚ) : Line := DedekindCut.principal (toLex (a, q) : Row)

/-- Principal cuts retain the lexicographic order. -/
theorem point_lt {a b : Label} {q r : ℚ} :
    point a q < point b r ↔ a < b ∨ (a = b ∧ q < r) :=
  DedekindCut.principal_lt_principal.trans Prod.Lex.toLex_lt_toLex

/-- Every nonempty open interval between distinct cuts contains a principal cut. -/
theorem between {x y : Line} (h : x < y) : ∃ a q, x < point a q ∧ point a q < y := by
  obtain ⟨z, hx, hy⟩ := exists_between h
  obtain ⟨p, hp, hz⟩ := (DedekindCut.lt_iff_exists (α := Row)).mp hx
  exact ⟨(ofLex p).1, (ofLex p).2, hp, hz.trans_lt hy⟩

/-- The interior of the completed block at a label. -/
def block (a : Label) : Set Line :=
  {x | ∃ q r, point a q < x ∧ x < point a r}

/-- A principal cut lies in the open block of its label. -/
theorem point_mem_block (a : Label) (q : ℚ) : point a q ∈ block a := by
  obtain ⟨r, hr⟩ := exists_lt q
  obtain ⟨s, hs⟩ := exists_gt q
  exact ⟨r, s, point_lt.mpr (.inr ⟨rfl, hr⟩), point_lt.mpr (.inr ⟨rfl, hs⟩)⟩

/-- The open intervals between rational points cover the block. -/
theorem block_open (a : Label) : IsOpen (block a) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨q, r, hx⟩
  exact ⟨Ioo (point a q) (point a r), fun _ hy ↦ ⟨q, r, hy⟩, isOpen_Ioo, hx⟩

instance (a : Label) : OrdConnected (block a) where
  out' := by
    rintro x ⟨q, _, hx, _⟩ y ⟨_, r, _, hy⟩ z ⟨hxz, hzy⟩
    exact ⟨q, r, hx.trans_le hxz, hzy.trans_lt hy⟩

/-- The open blocks are strictly ordered by their labels. -/
theorem block_lt {a b : Label} (h : a < b) {x y : Line}
    (hx : x ∈ block a) (hy : y ∈ block b) : x < y := by
  obtain ⟨_, q, _, hq⟩ := hx
  obtain ⟨r, _, hr, _⟩ := hy
  exact hq.trans ((point_lt.mpr (.inl h)).trans hr)

/-- The rational points are a countable dense subset of each block. -/
theorem block_secondCountable (a : Label) : SecondCountableTopology (block a) := by
  let f : ℚ → block a := fun q ↦ ⟨point a q, point_mem_block a q⟩
  have h01 : f 0 < f 1 := point_lt.mpr (.inr ⟨rfl, zero_lt_one⟩)
  have : Nontrivial (block a) := ⟨⟨_, _, h01.ne⟩⟩
  have hd : Dense (range f) := by
    apply dense_of_exists_between
    intro x y hxy
    obtain ⟨b, q, hx, hy⟩ := between (show x.val < y.val from hxy)
    rcases lt_trichotomy a b with h | rfl | h
    · exact (hy.asymm (block_lt h y.property (point_mem_block b q))).elim
    · exact ⟨f q, mem_range_self q, hx, hy⟩
    · exact (hx.asymm (block_lt h (point_mem_block b q) x.property)).elim
  have : SeparableSpace (block a) := ⟨⟨_, countable_range _, hd⟩⟩
  exact SecondCountableTopology.of_separableSpace_orderTopology _

/-- The union of the open blocks. -/
def W : Set Line := ⋃ i, block (index.symm i)

/-- The open blocks provide one window for each countable ordinal. -/
def windows : Windows W where
  piece i := block (index.symm i)
  nonempty i := ⟨_, point_mem_block _ 0⟩
  isOpen i := block_open _
  disjoint := by
    intro i j hij
    apply disjoint_left.mpr
    intro x hx hy
    rcases lt_or_gt_of_ne (index.symm.injective.ne hij) with h | h
    · exact lt_irrefl _ (block_lt h hx hy)
    · exact lt_irrefl _ (block_lt h hy hx)
  small i := block_secondCountable _
  cover := rfl

end TopologyByExample.WindowCone
