/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Labelling all smaller cardinalities

In an infinite set there are enough distinct labels for all possible cardinalities
of its subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

/-- There are at most `κ` cardinals less than or equal to an infinite cardinal `κ`. -/
theorem mk_Iic_le_lift {κ : Cardinal.{0}} (h : ℵ₀ ≤ κ) : #(Iic κ) ≤ Cardinal.lift.{1} κ := by
  have hl : ℵ₀ ≤ Cardinal.lift.{1} κ := aleph0_le_lift.mpr h
  rw [← insert_Iio]
  exact mk_insert_le.trans (add_le_of_le hl (mk_Iio_le_lift κ) (one_le_aleph0.trans hl))

theorem size_labels (D : Type) (h : ℵ₀ ≤ #D) : Nonempty (Iic #D ↪ D) :=
  lift_mk_le'.mp (by rw [lift_uzero]; exact mk_Iic_le_lift h)

end TopologyByExample.NoetherianBase
