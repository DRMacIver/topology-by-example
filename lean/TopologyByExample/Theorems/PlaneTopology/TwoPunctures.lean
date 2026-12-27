/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Complex.Convex

/-!
# The plane punctured at zero and minus one

These punctures distinguish the two returns detected by the sum of
consecutive iterates of a quadratic. The positive real half-plane
will provide nullhomotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace TwoPunctures

/-- Removing the two real points zero and minus one. -/
def region : Set ℂ := {z | z ≠ 0 ∧ z ≠ -1}

/-- The twice-punctured plane with its ordinary topology. -/
abbrev Space := ↥region

/-- Its defining nonvanishing test. -/
theorem mem_iff {z : ℂ} : z ∈ region ↔ z ≠ 0 ∧ z ≠ -1 := Iff.rfl

/-- It is a plane domain, open by the two inequalities. -/
theorem isOpen_region : IsOpen region :=
  (isOpen_ne_fun continuous_id (continuous_const (y := (0 : ℂ)))).inter
    (isOpen_ne_fun continuous_id (continuous_const (y := (-1 : ℂ))))

/-- The positive real half-plane is in the twice-punctured plane. -/
theorem mem_of_re_pos {z : ℂ} (hz : 0 < z.re) : z ∈ region := by
  constructor <;> rintro rfl <;> norm_num at hz

/-- One is a convenient base point. -/
def base : Space := ⟨1, mem_of_re_pos (by simp)⟩

/-- A map landing in the right half-plane contracts to one. -/
theorem homotopic_const_of_re_pos {X : Type*} [TopologicalSpace X] (f : C(X, Space))
    (hf : ∀ x, 0 < (f x).val.re) :
    f.Homotopic (ContinuousMap.const X base) := by
  let v := fun p : unitInterval × X ↦
    (1 - p.1.val) • (f p.2).val + p.1.val • (1 : ℂ)
  have hv : Continuous v := by unfold v; fun_prop
  have hm (p : unitInterval × X) : v p ∈ region := by
    apply mem_of_re_pos
    simp only [v, Complex.add_re, Complex.smul_re, smul_eq_mul, Complex.one_re]
    rcases p.1.property.1.eq_or_lt with h | h
    · rw [← h, sub_zero, one_mul, zero_mul, add_zero]
      exact hf p.2
    · exact add_pos_of_nonneg_of_pos
        (mul_nonneg (sub_nonneg.mpr p.1.property.2) (hf _).le) (mul_pos h one_pos)
  exact ⟨{
    toFun := fun p ↦ ⟨v p, hm p⟩
    continuous_toFun := hv.subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (by simp [v])
    map_one_left := fun x ↦ Subtype.ext (by simp [v, base])
  }⟩

end TwoPunctures

end TopologyByExample
