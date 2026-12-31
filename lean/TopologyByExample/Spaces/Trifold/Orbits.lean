/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Action
public import TopologyByExample.Spaces.ReflectedPower.Orbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Faces

/-!
# A finite family of triple chambers

Move the first two coordinates to one of the base representatives,
then use the kernel of the rigid label to adjust the last coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups.Trifold

open Signature TriangleGroups.Dual
open Reflected (Deck right fstWord sndWord)

/-- The subgroup acting on each fibre of the projection to the base. -/
abbrev K := μ.ker

theorem surface_blocks : ∃ S : Set second.W, S.Finite ∧
    ∀ w, ∃ x ∈ S, ∃ k : K, k.val.val * x = w := by
  let f (b : Bool) := if b then second.s 0 else (1 : second.W)
  have h (w : second.W) : ∃ b, (pos w 0).val * f b = w := by
    rcases pos_cases w 0 with e | e
    · exact ⟨false, by rw [e]; exact mul_one _⟩
    exact ⟨true, by rw [e]; exact second.cancel' _ _⟩
  choose b hb using h
  let key (w : second.W) := (b w, μ (pos w 0))
  let rep := Function.invFun key
  refine ⟨Set.range rep, finite_range _, fun w ↦ ⟨rep (key w), ⟨_, rfl⟩, ?_⟩⟩
  set y := rep (key w)
  have he : key w = key y := (Function.invFun_eq ⟨w, rfl⟩).symm
  obtain ⟨ha, hm⟩ := Prod.mk.inj he
  have hk : pos w 0 * (pos y 0)⁻¹ ∈ K :=
    MonoidHom.mem_ker.mpr (by rw [map_mul, map_inv, hm, mul_inv_cancel])
  refine ⟨⟨_, hk⟩, ?_⟩
  change ((pos w 0).val * (pos y 0).val⁻¹) * y = w
  rw [mul_assoc, show (pos y 0).val⁻¹ * y = f (b y) from
    inv_mul_eq_iff_eq_mul.mpr (hb y).symm, ← ha, hb]

/-- A triple of reflection words. -/
abbrev Words := (first.W × second.W) × second.W

/-- The words specifying the action of a deck transformation. -/
def words (g : Total) : Words := ((fstWord (base g), sndWord (base g)), lastWord g)

theorem blocks : ∃ S : Set Words, S.Finite ∧ ∀ w, ∃ x ∈ S, ∃ g, words g * x = w := by
  obtain ⟨S, hS, hs⟩ := Reflected.blocks
  obtain ⟨A, hA, ha⟩ := surface_blocks
  refine ⟨S ×ˢ A, hS.prod hA, fun w ↦ ?_⟩
  obtain ⟨x, hx, b, hb⟩ := hs w.1
  obtain ⟨y, hy, k, hk⟩ := ha ((right b).val⁻¹ * w.2)
  let g : Total := ⟨(right b * k.val, b), by
    change μ (right b * k.val) = μ (right b)
    rw [map_mul, MonoidHom.mem_ker.mp k.property, mul_one]⟩
  refine ⟨(x, y), ⟨hx, hy⟩, g, Prod.ext hb ?_⟩
  change ((right b).val * k.val.val) * y = w.2
  rw [mul_assoc, hk, mul_inv_cancel_left]

end TopologyByExample.TriangleGroups.Trifold
