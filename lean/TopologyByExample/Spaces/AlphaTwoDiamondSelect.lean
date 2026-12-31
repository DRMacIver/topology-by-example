/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondPrefix
public import TopologyByExample.Spaces.AlphaTwoDiamondFinite
public import TopologyByExample.Spaces.AlphaTwoDiamondFusion

/-!
# Selecting a sequence for a new row

A countable family of finite-coordinate restraints suffices to preserve
all existing cover commitments and the rich initial rows of each block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The three countable parts of an intermediate state. -/
structure Small (s : State) : Prop where
  rows : s.rows.Countable
  cols : s.cols.Countable
  req : s.req.Countable

/-- A coordinate, a requested detection on a block, or a covering request. -/
abbrev Requests (s : State) :=
  s.cols ⊕ (Fins s.rows × ℕ × ℕ) ⊕ (s.req × Fins s.rows)

/-- Each request imposes a finite set of zero coordinates. -/
def ask (s : State) : Requests s → Set X → Finset J → Prop
  | .inl j, _, d => j.val ∈ d
  | .inr (.inl (e,n,k)), S, d => Rich s.M s.cols e.val n → Detect s e.val n k S d
  | .inr (.inr (o,e)), S, d => Preserve s o.val e.val S d

variable {s : State}

theorem ask_valid (g : Good s) (b : Requests s) (S : Set X) (hs : S.Finite)
    (hl : S ⊆ block s.M s.rows) : ∃ d, ask s b S d := by
  rcases b with j | ⟨e,n,k⟩ | ⟨o,e⟩
  · exact ⟨{j.val}, Finset.mem_singleton_self _⟩
  · by_cases hr : Rich s.M s.cols e.val n
    · obtain ⟨d,hd⟩ := detect hr k hs
      exact ⟨d,fun _ ↦ hd⟩
    · exact ⟨∅,fun h ↦ (hr h).elim⟩
  · exact preserve g o.property e.property hs hl

/-- Selected terms with all the restrictions needed on the new compact
row that their infinite Boolean sums will generate. -/
structure Selection (s : State) (A : ℕ → Set X) where
  /-- The point selected from each prescribed set. -/
  y : ℕ → X
  h : Null y
  old : ∀ i, y i ∈ block s.M s.rows
  mem : ∀ i, y i ∈ A i
  rich : ∀ e : Finset R, ↑e ⊆ s.rows → ∀ n, Rich s.M s.cols e n → ∀ k,
    ∃ l ≥ k, ∃ m : Mask, Supports m s.cols ∧ (∀ x ∈ block s.M e, m x = 0) ∧
      m (spike s.M n l) ≠ 0 ∧ ∀ p : P, m (fun j ↦ entry y h j p) = 0
  cover : ∀ o ∈ s.req, ∀ e : Finset R, ↑e ⊆ s.rows →
    ∃ i, ∀ p : P, ∀ x ∈ block s.M e, holds (o i) ((fun j ↦ entry y h j p) + x)

theorem select (g : Good s) (hs : Small s) {A : ℕ → Set X}
    (ha : Meets (block s.M s.rows) A) : Nonempty (Selection s A) := by
  have : Countable s.cols := hs.cols.to_subtype
  have : Countable (Fins s.rows) := fins_countable hs.rows
  have : Countable s.req := hs.req.to_subtype
  have : Nonempty (Requests s) := ⟨.inl ⟨_,g.baseC 0 0⟩⟩
  obtain ⟨y,hy,hq⟩ := fusion ha (ask s) (ask_valid g)
  have h : Null y := by
    intro j
    by_cases hj : j ∈ s.cols
    · obtain ⟨N,d,hd,hz⟩ := hq (.inl ⟨j,hj⟩)
      exact ⟨N, fun i hi ↦ hz i hi (show j ∈ (↑d : Set J) from hd)⟩
    · refine ⟨0,fun i _ ↦ ?_⟩
      obtain ⟨c,hc,he⟩ := (hy i).1
      rw [← he]
      exact g.zero hc hj
  refine ⟨⟨y,h,fun i ↦ (hy i).1,fun i ↦ (hy i).2,?_,?_⟩⟩
  · intro e he n hr k
    obtain ⟨N,d,hd,hz⟩ := hq (.inr (.inl (⟨e,he⟩,n,k)))
    exact Detect.sum (hd hr) h hz
  · intro o ho e he
    obtain ⟨N,d,hd,hz⟩ := hq (.inr (.inr (⟨o,ho⟩,⟨e,he⟩)))
    exact Preserve.sum hd h hz

end TopologyByExample.Alpha.DiamondGroup
