/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsSchedule
public import TopologyByExample.Spaces.DiamondRowsConstruction
public import TopologyByExample.Spaces.DelayedRowsThinning

/-!
# A construction with eventual tests under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

/-- A sequence of legal blocks with repetitions of every countable request. -/
structure Construction where
  /-- The requests indexed by the stages. -/
  g : Ω → ℕ × Set Ω
  /-- Each countable request occurs cofinally often. -/
  cofinal : Cofinal g
  /-- All the rows of the blocks receive labels. -/
  labels : Slots
  /-- The blocks of rows. -/
  blocks : Ω → Block
  /-- A test at a stage controls only those rows not supported below that stage. -/
  legal : ∀ a, Legal cofinal.schedule labels blocks a (blocks a)

namespace Construction

/-- The continuum hypothesis suffices for a schedule and a legal play. -/
theorem exists_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nonempty Construction := by
  obtain ⟨g, hg⟩ := exists_cofinal h
  obtain ⟨S⟩ := exists_slots
  obtain ⟨d, hd⟩ := build hg.schedule S
  exact ⟨g, hg, S, d, hd⟩

variable (C : Construction)

/-- Regard the construction as a run of the general recursion. -/
def toRun : Run := ⟨C.cofinal.schedule, C.labels, C.blocks, C.legal⟩

/-- The row with a given label. -/
abbrev x : Ω → Cantor := C.toRun.x

/-- The subspace consisting of the constructed rows. -/
abbrev Space := C.toRun.Space

/-- Rows with support extending beyond the initial segment occur later. -/
theorem later_of_large {a i : Ω} (hi : C.x i ∉ PowBelow a) :
    C.x i ∈ later C.blocks a := by
  have h : a < (C.labels.slot i).1 := by
    by_contra! h
    exact hi (below_mono h ((C.legal _).ok.1 _))
  exact mem_biUnion (s := Ioi a) (x := (C.labels.slot i).1)
    h (mem_range_self (C.labels.slot i).2)

/-- Each active test realizes all patterns on the final space outside
the exempt initial segment. -/
theorem full {a : Ω} {T : Test} (ht : (C.blocks a).test = some T) :
    T.Full (range C.x \ PowBelow a) := by
  apply (full_later C.legal ht).mono
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨C.later_of_large hi, hi⟩

end Construction

end TopologyByExample.DelayedRows
