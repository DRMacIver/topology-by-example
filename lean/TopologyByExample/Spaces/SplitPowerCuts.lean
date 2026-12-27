/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerThin

/-!
# Binary cuts at a split point

A cut takes different values on the two copies over its own
base and a common value on both copies over any other base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {A : SplitSet} {I : Type}

/-- The copy of a split base with prescribed side. -/
noncomputable def twin (y : A.Y) (t : Bool) : A.Point := mk y.val t

theorem twin_self (y : A.Y) (t : Bool) : coord (twin y t) y = t :=
  coord_mk_of_eq rfl

theorem twin_other {y z : A.Y} (h : y ≠ z) (t : Bool) :
    coord (twin z t) y = lexB y.val z.val :=
  coord_mk_of_ne (fun e ↦ h (Subtype.ext e))

theorem twin_right {y z : A.Y} (h : LexLt y.val z.val) :
    coord (twin z false) y = true :=
  (twin_other (fun e ↦ (lexLt_iff_firstDiff.mp h).1 (congrArg Subtype.val e)) _).trans
    (lexB_eq_true.mpr h)

/-- Tuples recording the indicated side of a cut in one factor. -/
def testCut (i : I) (y : A.Y) (t : Bool) : Set (I → A.Point) :=
  {p | coord (p i) y = t}

theorem open_cut (i : I) (y : A.Y) (t : Bool) : IsOpen (testCut i y t) :=
  (isOpen_discrete ({t} : Set Bool)).preimage
    ((continuous_coord y).comp (continuous_apply i))

theorem SplitSet.nonempty (A : SplitSet) : A.Y.Nonempty := by
  by_contra h
  exact A.uncountable ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)

end TopologyByExample.SplitPower
