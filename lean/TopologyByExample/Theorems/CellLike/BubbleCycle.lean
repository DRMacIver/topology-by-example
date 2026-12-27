/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BubbleGenerator

/-!
# Realizing supported integral cycles

Subtracting the cone on the boundary projects onto the
cycles. Its value on every supported generator has a square
realization, hence so does every supported cycle.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Bubble

open ChainData IntegerArray Weights

variable {P : Type} [Fintype P] {s : Finset P} {o a b c : P} {x : Triangles P}

theorem project (ho : o ∈ s) (hx : Within (TripleIn s) x) :
    x - cone o (boundary x) ∈ subgroup ho := by
  let f : Triangles P →+ Triangles P := AddMonoidHom.id _ - (cone o).comp boundary
  change f x ∈ subgroup ho
  rw [← expansion x, map_sum]
  apply (subgroup ho).sum_mem
  rintro ⟨i, j, k⟩ _
  by_cases hz : x (i, j, k) = 0
  · rw [hz, zero_smul, map_zero]
    exact (subgroup ho).zero_mem
  obtain ⟨hi, hj, hk⟩ := hx _ hz
  rw [map_zsmul]
  exact (subgroup ho).zsmul_mem (generator ho hi hj hk) _

theorem realize (ho : o ∈ s) (hx : Within (TripleIn s) x) (hc : boundary x = 0) :
    ∃ u, Bubble s o x u := by
  have h := project ho hx
  rw [hc, map_zero, sub_zero] at h
  exact h

theorem correction (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hx : Within (TripleIn s) x)
    (he : boundary x = rim a b c) : ∃ u, Bubble s a (x - atom (a, b, c)) u := by
  apply realize ha (hx.sub (within_atom ⟨ha, hb, hc⟩))
  rw [map_sub, boundary_atom, he, sub_self]

end Bubble

end TopologyByExample.CellLike
