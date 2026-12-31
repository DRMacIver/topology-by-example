/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Unitary
public import TopologyByExample.Spaces.CWGMVAxes

/-!
# Pointwise multiplication on third homology

In degree three the diagonal of the special unitary group carries
a class to the sum of its two axis inclusions. Applying a based map
on each factor and then multiplying gives additivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV

/-- The diagonal into a product of two copies. -/
def diagonal : C(SU, SU × SU) := ⟨fun x ↦ (x, x), continuous_id.prodMk continuous_id⟩

/-- Second axis through the identity. -/
def otherAxis : C(SU, SU × SU) := ⟨fun x ↦ (1, x), continuous_const.prodMk continuous_id⟩

theorem push_diagonal (x : H SU 3) :
    push diagonal 3 x = push (axis SU (1 : SU)) 3 x + push otherAxis 3 x := by
  have : PathConnectedSpace SU :=
    have := euclSphere_pathConnected 2
    sphere.symm.pathConnectedSpace
  let y := push diagonal 3 x - push otherAxis 3 x
  have hy : push ContinuousMap.snd 3 y = 0 := by
    unfold y
    rw [map_sub, push_comp, push_comp]
    exact sub_self _
  have he : push ContinuousMap.fst 3 y = x := by
    unfold y
    rw [map_sub, push_comp, push_comp]
    change push (ContinuousMap.id SU) 3 x - push (ContinuousMap.const SU (1 : SU)) 3 x = x
    rw [push_id, push_const _ (by decide), sub_zero]
  have h := of_snd_zero sphere (by decide) (1 : SU) y hy
  rw [he] at h
  exact sub_eq_iff_eq_add.mp h.symm

theorem push_mul {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {f g : C(SU, G)} (hf : f 1 = 1) (hg : g 1 = 1) (x : H SU 3) :
    push (f * g) 3 x = push f 3 x + push g 3 x := by
  let m : C(SU × SU, G) := ⟨fun p ↦ f p.1 * g p.2,
    (f.continuous.comp continuous_fst).mul (g.continuous.comp continuous_snd)⟩
  have he : m.comp (axis SU (1 : SU)) = f := by
    apply ContinuousMap.ext
    intro a
    change f a * g 1 = _
    rw [hg, mul_one]
  have hk : m.comp otherAxis = g := by
    apply ContinuousMap.ext
    intro a
    change f 1 * g a = _
    rw [hf, one_mul]
  change push (m.comp diagonal) 3 x = _
  rw [← push_comp, push_diagonal, map_add, push_comp, push_comp, he, hk]

end TopologyByExample.SpecialTwo
