/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphOrbit

/-!
# The trivial group of skew maps

The action determines the skew map. Its first coordinate recovers
the derivative, and evaluation at two heights recovers the affine
coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

theorem AxisMap.ext {u v : AxisMap} (h : ∀ x, u x = v x) : u = v := by
  have hf : u.toHomeomorph = v.toHomeomorph := Homeomorph.ext h
  have hd : u.slope = v.slope := by
    funext x
    have ht := u.differential x
    rw [hf] at ht
    exact ht.unique (v.differential x)
  cases u
  cases v
  congr

theorem Rise.ext {u v : Rise} (h : ∀ x, u x = v x) : u = v := by
  have hb : u.bias = v.bias := by simpa using h 0
  have hs : u.scale = v.scale := add_right_cancel (by
    have ht : u.scale + u.bias = v.scale + v.bias := by simpa using h 1
    rw [hb] at ht
    exact ht)
  cases u
  cases v
  congr

theorem Skew.ext {u v : Skew} (h : ∀ p, u p = v p) : u = v := by
  have hb : u.base = v.base := AxisMap.ext fun x ↦ congrArg Prod.fst (h (x, 0))
  have ho : u.over = v.over := funext fun x ↦ Rise.ext fun y ↦ congrArg Prod.snd (h (x, y))
  cases u
  cases v
  congr

theorem closed_refl : ClosedGroup {Skew.refl} := by
  refine ⟨rfl, ?_, ?_⟩
  · rintro _ _ rfl rfl
    exact Skew.ext (fun p ↦ (Skew.trans_apply _ _ p).trans (Skew.refl_apply _))
  rintro _ rfl
  exact Skew.ext (fun p ↦ by
    have h := Skew.refl.symm_apply_apply p
    rw [Skew.refl_apply] at h
    exact h.trans (Skew.refl_apply _).symm)

theorem stable_empty : Stable {Skew.refl} ∅ := by
  refine ⟨injOn_empty _, fun _ _ _ h ↦ h.elim, ?_⟩
  rintro _ rfl p _ _
  exact Skew.refl_apply p

end TopologyByExample.JonesGraph
