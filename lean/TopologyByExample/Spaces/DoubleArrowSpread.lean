/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Analysis.Real.Cardinality

/-!
# The spread of the double arrow square

Pair the two ends of each jump in the order. Opposite open rays isolate
each pair in the resulting subspace of the square.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.DoubleArrow

/-- The square of the double arrow space has an uncountable discrete subspace. -/
theorem not_countableSpread_square : ¬ CountableSpread (DoubleArrow × DoubleArrow) := by
  intro h
  let e (x : Ioo (0 : ℝ) 1) : I := ⟨x.val, x.property.1.le, x.property.2.le⟩
  let l (x : Ioo (0 : ℝ) 1) := lower (e x) (Subtype.coe_lt_coe.2 x.property.1)
  let u (x : Ioo (0 : ℝ) 1) := upper (e x) (Subtype.coe_lt_coe.2 x.property.2)
  have hc := CountableSpread.countable_index (fun x ↦ (u x, l x))
    (fun x ↦ Ioi (l x) ×ˢ Iio (u x)) (fun _ ↦ isOpen_Ioi.prod isOpen_Iio) (by
      intro x y
      change l x < u y ∧ l y < u x ↔ x = y
      simp only [l, u, lower_lt_upper]
      exact ⟨fun hp ↦ Subtype.ext (congrArg Subtype.val (le_antisymm hp.1 hp.2)),
        by rintro rfl; exact ⟨le_rfl, le_rfl⟩⟩)
  have hm := Cardinal.mk_le_aleph0_iff.mpr hc
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

end TopologyByExample.DoubleArrow
