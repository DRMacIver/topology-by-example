/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Action
public import TopologyByExample.Spaces.ReflectedPower.NoCross
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A fixed-point-free homeomorphism of the reflected base

An odd word of trivial label normalises the action. Its left
translation on the second plane descends, and the incompatible
fixed-letter counts rule out every fixed point downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open Signature
open PairedPlanes (Cover)

private def moveBy (w : second.W) (z : Cover) : Cover := (z.1, second.move w z.2)

private theorem move_congr {w : second.W} (hw : full w = 1) (g : Deck) (z : Cover) :
    project (moveBy w (g • z)) = project (moveBy w z) := by
  let u : second.D := ⟨w * sndWord g * w⁻¹, by
    rw [MonoidHom.mem_ker, map_mul, map_mul, map_inv, snd_even, mul_one, mul_inv_cancel]⟩
  have hu : σ u = σ (right g) := by
    rw [← full_even, ← full_even]
    change full (w * sndWord g * w⁻¹) = full (sndWord g)
    rw [map_mul, map_mul, map_inv, hw, inv_one, one_mul, mul_one]
  let k : Deck := ⟨(left g, u), (agreement g).trans hu.symm⟩
  refine project_eq.mpr ⟨k, Prod.ext rfl ?_⟩
  change second.move (w * sndWord g * w⁻¹) (second.move w z.2) =
    second.move w (second.move (sndWord g) z.2)
  rw [move_mul, move_inv, move_mul]

private def descend (w : second.W) (hw : full w = 1) : C(Base, Base) where
  toFun := Quotient.lift (project ∘ moveBy w) fun _ _ h ↦ by
    obtain ⟨g, rfl⟩ := (show ∃ g : Deck, g • _ = _ from h)
    exact move_congr hw g _
  continuous_toFun := base_cover.isOpenQuotientMap.isQuotientMap.continuous_iff.mpr
    (base_cover.continuous.comp (continuous_fst.prodMk
      ((second.continuous_move w).comp continuous_snd)))

private theorem inverse {w : second.W} (hw : full w = 1) (hi : full w⁻¹ = 1) :
    Function.LeftInverse (descend w⁻¹ hi) (descend w hw) := by
  intro z
  obtain ⟨y, rfl⟩ := base_cover.surjective z
  exact congrArg project (Prod.ext rfl (second.move_inv w y.2))

theorem reflected_motion : ∃ f : Base ≃ₜ Base, ∀ x, f x ≠ x := by
  obtain ⟨w, hw, ho⟩ := odd_word
  have hi : full w⁻¹ = 1 := by rw [map_inv, hw, inv_one]
  let f : Base ≃ₜ Base := {
    toFun := descend w hw
    invFun := descend w⁻¹ hi
    left_inv := inverse hw hi
    right_inv := by
      simpa only [Function.RightInverse, inv_inv] using inverse hi (by rw [inv_inv, hw])
    continuous_toFun := (descend w hw).continuous
    continuous_invFun := (descend w⁻¹ hi).continuous }
  refine ⟨f, fun z hz ↦ ?_⟩
  obtain ⟨y, rfl⟩ := base_cover.surjective z
  obtain ⟨g, hg⟩ := project_eq.mp (show project y = project (moveBy w y) from hz.symm)
  have he : second.move (sndWord g * w) y.2 = y.2 := by
    rw [move_mul]
    exact congrArg Prod.snd hg
  refine no_cross y.1.property y.2.property (u := left g) (v := sndWord g * w)
    (congrArg (fun z : Cover ↦ z.1.val) hg) (congrArg Subtype.val he) ?_ ?_
  · rw [map_mul, snd_even, ho, one_mul]
  rw [map_mul, hw, mul_one, agreement]
  exact (full_even (right g)).symm

assert_standard_axioms reflected_motion

end TopologyByExample.TriangleGroups.Reflected
