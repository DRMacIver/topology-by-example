/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.RequirementLift
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Row

/-!
# Comparison rows are absolute for old name tables

The only forced assertion used in a comparison is inclusion of two
named sets. It is absolute between the paired generic extensions, so
the old row is unchanged if the index sets agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset M.carrier} {a b p X : ZFSet.{u}} {wide : Bool}

/-- An unchanged first uncountable ordinal gives the same alphabet in both widths. -/
theorem letters_eq (he : aleph1In W = aleph1In V) (wide : Bool) :
    letters W wide = letters V wide := by
  cases wide
  · rfl
  exact he

theorem entries_eq (he : aleph1In W = aleph1In V) (wide : Bool) :
    entries W wide = entries V wide :=
  congrArg₂ ZFSet.prod (letters_eq he wide) he

/-- Inclusion of two old names is forced at exactly the same conditions. -/
theorem forcedSub_lift_iff (h : M.carrier ⊆ N.carrier) (hp : p ∈ P.P)
    (ha : Name P a) (hb : Name P b) :
    ForcedSub N.carrier P.P P.le p a b ↔ ForcedSub M.carrier P.P P.le p a b :=
  subTest.forced_lift_iff h ha hb ha hb hp fun _ _ _ ↦ Iff.rfl

/-- Reuse any comparison row at the same width after a change of ground. -/
theorem row_lift (h : M.carrier ⊆ N.carrier) (he : aleph1In N.carrier = aleph1In M.carrier)
    (hn : ∀ ⦃e⦄, e ∈ entries M.carrier wide → Name P (apply X e)) :
    row N.carrier P.P P.le X wide = row M.carrier P.P P.le X wide := by
  ext z
  rw [mem_row, mem_row, entries_eq he]
  refine exists_congr fun _ ↦ and_congr_right fun hp ↦
    exists_congr fun _ ↦ and_congr_right fun ha ↦
    exists_congr fun _ ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦ ?_
  exact forcedSub_lift_iff h hp (hn ha) (hn hb)

end TopologyByExample.Forcing.CaptureIteration
