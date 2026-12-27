/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionCoordinates
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Restriction to individual factors

Take a slice through a chosen point, then project the image and the inverse image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)]

open Classical in
/-- Insert the varying coordinate through a fixed base point. -/
noncomputable def slice (X : I → Type) [∀ i, Nonempty (X i)] (i : I) (u : X i) :
    ∀ j, X j := update (Classical.arbitrary _) i u

omit [∀ i, TopologicalSpace (X i)] in
theorem slice_self (i : I) (u : X i) : slice X i u i = u := by
  classical
  exact update_self _ _ _

theorem continuous_slice (i : I) : Continuous (slice X i) := by
  classical
  exact continuous_const.update i continuous_id

variable [∀ i, T2Space (X i)]

/-- The homeomorphism on a given coordinate. -/
noncomputable def Cross.factor (hc : Cross X) (h : (∀ i, X i) ≃ₜ (∀ i, X i))
    (i : I) : X i ≃ₜ X i where
  toFun u := h (slice X i u) i
  invFun u := h.symm (slice X i u) i
  left_inv u := by
    have he := hc.depends h.symm.continuous (slice_self i (h (slice X i u) i))
    rw [h.symm_apply_apply, slice_self] at he
    exact he
  right_inv u := by
    have he := hc.depends h.continuous (slice_self i (h.symm (slice X i u) i))
    rw [h.apply_symm_apply, slice_self] at he
    exact he
  continuous_toFun := (continuous_apply i).comp (h.continuous.comp (continuous_slice i))
  continuous_invFun := (continuous_apply i).comp (h.symm.continuous.comp (continuous_slice i))

theorem Cross.factor_apply (hc : Cross X) (h : (∀ i, X i) ≃ₜ (∀ i, X i))
    (x : ∀ i, X i) (i : I) : hc.factor h i (x i) = h x i :=
  hc.depends h.continuous (slice_self i (x i))

/-- Assemble coordinate maps into a homeomorphism of the whole product. -/
noncomputable def Cross.assemble (hc : Cross X) :
    (∀ i, X i ≃ₜ X i) ≃* ((∀ i, X i) ≃ₜ (∀ i, X i)) where
  toFun := _root_.Homeomorph.piCongrRight
  invFun := hc.factor
  left_inv f := funext fun i ↦ _root_.Homeomorph.ext fun x ↦ congrArg (f i) (slice_self i x)
  right_inv h := _root_.Homeomorph.ext fun x ↦ funext (hc.factor_apply h x)
  map_mul' _ _ := rfl

end TopologyByExample.BernsteinAction
