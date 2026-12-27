/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Fill
public import TopologyByExample.Theorems.ConnectedCuts.NormHull

/-!
# Coset sums avoiding the missing coordinate

Ignore the coset containing zero. On the remaining cosets the sums are
independent of how we restore the missing coordinate. These continuous
homomorphisms have kernels covering the restricted norm hull.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Window

open Classical in
/-- The restricted norm, set to zero on the omitted coset. -/
def record (W : Window) : Bits →+ Full where
  toFun f a := if a ∈ W.val then 0 else W.norm (fill 0 f) a
  map_zero' := by
    have he : fill 0 0 = 0 := by
      funext a
      by_cases ha : a = 0
      · rw [ha, fill_zero]
        rfl
      · rw [fill_of_ne _ _ ha]
        rfl
    funext a
    simp only [he, map_zero, Pi.zero_apply, ite_self]
  map_add' := by
    intro f g
    funext a
    by_cases ha : a ∈ W.val <;> simp [ha, fill_linear]

open Classical in
theorem record_apply (W : Window) (f : Bits) (a : V) :
    W.record f a = if a ∈ W.val then 0 else W.norm (fill 0 f) a := rfl

theorem continuous_record (W : Window) : Continuous W.record := by
  apply continuous_pi
  intro a
  simp only [record_apply]
  by_cases ha : a ∈ W.val
  · simp only [ite_eq_left ha]
    exact continuous_const
  · simp only [ite_eq_right ha]
    exact (continuous_apply a).comp (W.continuous_norm.comp (continuous_fill 0))

theorem add_ne_zero {W : Window} {a w : V} (ha : a ∉ W.val) (hw : w ∈ W.val) :
    a + w ≠ 0 := by
  intro h
  have : a = w := by
    simpa only [add_assoc, ZModModule.add_self, add_zero, zero_add] using congrArg (· + w) h
  exact ha (this.symm ▸ hw)

theorem record_restriction {W : Window} {a : V} (ha : a ∉ W.val) (f : Full) :
    W.record (restriction f) a = W.norm f a := by
  rw [record_apply, ite_eq_right ha, norm_apply, norm_apply]
  refine Finset.sum_congr rfl fun w hw ↦ ?_
  rw [fill_of_ne _ _ (add_ne_zero ha (W.property.mem_toFinset.mp hw))]
  rfl

theorem record_zero {W : Window} {f : Full} (h : W.norm f = 0) :
    W.record (restriction f) = 0 := by
  funext a
  by_cases ha : a ∈ W.val
  · rw [record_apply, ite_eq_left ha]
    rfl
  · rw [record_restriction ha, h]

end Window

/-- Functions satisfying at least one of the restricted norm conditions. -/
def covered : Set Bits := {f | ∃ W : Window, W.record f = 0}

theorem hull_covered : (hull : Set Bits) ⊆ covered := by
  rintro _ ⟨f, hf, rfl⟩
  obtain ⟨W, _, hw⟩ := mem_fullHull.mp hf ∅ Set.finite_empty (notMem_empty _)
  exact ⟨W, Window.record_zero hw⟩

end TopologyByExample.ConnectedCuts.Boolean
