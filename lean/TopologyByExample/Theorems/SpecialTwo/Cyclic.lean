/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Unitary
public import TopologyByExample.Spaces.CWGMVAxes
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup

/-!
# Separating two classes in third homology

If one class carried by the three-sphere is detected with infinite
order, any homomorphism killing that class on a cyclic domain vanishes.
Equivalently, a detecting map cannot kill a second nonzero class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV

theorem not_cyclic {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (a b : C(SU, X)) (p : C(X, Y)) (y : Y)
    (ha : Function.Injective (push (p.comp a) 3))
    (hb : Function.Injective (push b 3))
    (hp : p.comp b = ContinuousMap.const _ y) : ¬IsAddCyclic (H X 3) := by
  intro hc
  let e := topEquiv sphere (by decide)
  let x := e.symm 1
  have hx : e x = 1 := e.apply_symm_apply _
  obtain ⟨v, hv⟩ := hc.exists_zsmul_surjective
  obtain ⟨k, hk⟩ := hv (push a 3 x)
  obtain ⟨l, hl⟩ := hv (push b 3 x)
  dsimp only at hk hl
  have h : l • x = 0 := by
    apply ha
    rw [map_zero, ← push_comp, map_zsmul, ← hk, smul_comm l k, hl, map_zsmul,
      push_comp, hp, push_const _ (by decide), zsmul_zero]
  have h₀ := congrArg e h
  rw [map_zsmul, hx, zsmul_eq_mul, mul_one, Int.cast_id, map_zero] at h₀
  rw [h₀, zero_smul, ← map_zero (push b 3)] at hl
  exact zero_ne_one ((map_zero e).symm.trans ((congrArg e (hb hl)).trans hx))

end TopologyByExample.SpecialTwo
