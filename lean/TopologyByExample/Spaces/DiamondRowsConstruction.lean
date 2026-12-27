/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsInitial
public import TopologyByExample.Spaces.DiamondRowsUnions

/-!
# A space of rows with simultaneous tests

To compute each block we fill the unseen future with default values.
Legality is independent of this choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

open Classical in
private def move (D : Schedule) (S : Slots) (a : Ω) (p : ∀ b, b < a → Block) : Block :=
  let d := fun b ↦ if h : b < a then p b h else default
  if h : ∃ z, Legal D S d a z then h.choose else default

/-- Well-founded recursion supplies a sequence obeying the rules at every stage. -/
theorem build (D : Schedule) (S : Slots) : ∃ d : Ω → Block, ∀ a, Legal D S d a (d a) := by
  let d : Ω → Block := WellFoundedLT.fix (move D S)
  refine ⟨d, ?_⟩
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let e (b : Ω) := if b < a then d b else default
    have he : EqOn d e (Iio a) := fun b hb ↦ (ite_eq_left (show b < a from hb)).symm
    have h : ∃ z, Legal D S e a z := by
      obtain ⟨z, hz⟩ := exists_legal D S (previous ih)
      exact ⟨z, hz.transfer he⟩
    have hd : d a = h.choose := by
      change WellFoundedLT.fix (move D S) a = _
      rw [WellFoundedLT.fix_eq]
      exact dite_eq_left h
    rw [hd]
    exact h.choose_spec.transfer he.symm

/-- A choice of guesses and labelling together with a legal sequence of blocks. -/
structure Run where
  /-- The support requests, test families and exemptions. -/
  schedule : Schedule
  /-- An assignment of labels to blocks. -/
  labels : Slots
  /-- The sequence of blocks. -/
  blocks : Ω → Block
  /-- The rules hold at each stage. -/
  legal : ∀ a, Legal schedule labels blocks a (blocks a)

namespace Run

variable (C : Run)

/-- The row corresponding to each label. -/
def x : Ω → Cantor := C.labels.x C.blocks

/-- The space of rows, with the topology of pointwise convergence. -/
abbrev Space := ↥(range C.x)

/-- A row vanishes from its own label onwards. -/
theorem below (i : Ω) : C.x i ∈ PowBelow i := by
  intro j hj
  exact (C.legal _).ok.1 _ _ ((C.labels.le i).trans hj)

/-- Each row is supported on a countable initial segment. -/
theorem small (i : Ω) : (support (C.x i)).Countable := by
  refine (OmegaOne.countable_Iio i).mono fun j hj ↦ ?_
  change j < i
  apply lt_of_not_ge
  intro h
  exact Bool.noConfusion ((C.below i j h).symm.trans hj)

/-- Every row in any block occurs in the space. -/
theorem mem (a : Ω) (n : ℕ) : (C.blocks a).row n ∈ range C.x :=
  C.labels.mem C.blocks a n

end Run

/-- A run using diamond guesses, with all later rows subject to each test. -/
structure Construction where
  /-- The diamond sequence with tags. -/
  oracle : Oracle
  /-- A labelling of the blocks. -/
  labels : Slots
  /-- The blocks produced in the recursion. -/
  blocks : Ω → Block
  /-- Each block is legal for the schedule of the diamond sequence. -/
  legal : ∀ a, Legal oracle.schedule labels blocks a (blocks a)

namespace Construction

/-- Diamond suffices for the construction. -/
theorem exists_of_diamond (h : OrdinalCombinatorics.Diamond) : Nonempty Construction := by
  obtain ⟨D⟩ := exists_oracle h
  obtain ⟨S⟩ := exists_slots
  obtain ⟨d, hd⟩ := build D.schedule S
  exact ⟨D, S, d, hd⟩

variable (C : Construction)

/-- Forget the prediction property of the schedule. -/
def toRun : Run := ⟨C.oracle.schedule, C.labels, C.blocks, C.legal⟩

/-- The row with a given label. -/
abbrev x : Ω → Cantor := C.toRun.x

/-- The space of rows with its product subspace topology. -/
abbrev Space := C.toRun.Space

end Construction

end TopologyByExample.DiamondRows
