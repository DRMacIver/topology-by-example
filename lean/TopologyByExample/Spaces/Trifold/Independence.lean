/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Labels
public import TopologyByExample.Spaces.ReflectedPower.Labels
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

/-!
# The two labels of the middle triangle group are independent

A short word is trivial for the new rigid label and nontrivial
for the reflected label. Simplicity of the alternating group then
makes the simultaneous quotient the full product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Function Subgroup

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters
open Reflected (σ)

theorem separates : ∃ w, μ w = 1 ∧ σ w ≠ 1 := by
  refine ⟨(second.rot 0 * (second.rot 1)⁻¹) ^ 30, ?_, ?_⟩
  · rw [map_pow, map_mul, map_inv, realizes.left, realizes.right]
    apply Equiv.ext
    decide +kernel
  rw [map_pow, map_mul, map_inv, Reflected.first_label, Reflected.second_label]
  intro h
  exact (by decide +kernel :
    ((Reflected.firstLabel * Reflected.secondLabel⁻¹) ^ 30) 0 ≠ 0) (Equiv.congr_fun h 0)

theorem kernel_onto {b} (hb : b ∈ G) : ∃ x, μ x = 1 ∧ σ x = b := by
  let g := σ.codRestrict G fun x ↦ by rw [← Reflected.range_label]; exact ⟨x, rfl⟩
  have hg : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := show y ∈ σ.range by rwa [Reflected.range_label]
    exact ⟨x, rfl⟩
  have : (μ.ker.map g).Normal := Normal.map inferInstance g hg
  have he : μ.ker.map g = ⊤ := by
    refine (alternatingGroup.normal_subgroup_eq_bot_or_eq_top (by simp)).resolve_left ?_
    intro h
    obtain ⟨w, hw, hn⟩ := separates
    have hm : g w ∈ μ.ker.map g := ⟨w, hw, rfl⟩
    rw [h, mem_bot] at hm
    exact hn (congrArg Subtype.val hm)
  obtain ⟨x, hx, heq⟩ := show (⟨b, hb⟩ : G) ∈ μ.ker.map g by rw [he]; exact mem_top _
  exact ⟨x, hx, congrArg Subtype.val heq⟩

theorem independent {a b} (ha : a ∈ G) (hb : b ∈ G) : ∃ x, μ x = a ∧ σ x = b := by
  obtain ⟨x, rfl⟩ := show a ∈ μ.range by rwa [range_label]
  have hx : σ x ∈ G := by rw [← Reflected.range_label]; exact ⟨x, rfl⟩
  obtain ⟨y, hy, hy'⟩ := kernel_onto (G.mul_mem hb (G.inv_mem hx))
  exact ⟨y * x, by rw [map_mul, hy, one_mul], by rw [map_mul, hy', inv_mul_cancel_right]⟩

end TopologyByExample.TriangleGroups.Trifold
