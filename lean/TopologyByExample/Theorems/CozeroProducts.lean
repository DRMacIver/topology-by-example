/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.GridProperties

/-!
# Cozero complements in products with a strongly connected factor

A continuous real function is constant along the strongly connected fibres.
The other projection is open, so pulling back a cozero complement also preserves density.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.CozeroComplementedSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A strongly connected second factor preserves cozero complementation. -/
theorem prod_stronglyConnected (hx : CozeroComplementedSpace X) (hy : StronglyConnectedSpace Y) :
    CozeroComplementedSpace (X × Y) := by
  refine ⟨fun U hu ↦ ?_⟩
  cases isEmpty_or_nonempty Y with
  | inl h =>
    exact ⟨U, hu, disjoint_left.mpr fun p ↦ isEmptyElim p.2, fun p ↦ isEmptyElim p.2⟩
  | inr h =>
    obtain ⟨b⟩ := h
    let i : X → X × Y := fun x ↦ (x, b)
    have hi : Continuous i := continuous_id.prodMk continuous_const
    obtain ⟨V, hv, hd, hc⟩ := hx.out _ (hu.preimage hi)
    have he : U = Prod.fst ⁻¹' (i ⁻¹' U) := by
      obtain ⟨f, hf, hfU⟩ := hu
      ext ⟨x, y⟩
      have eq := hy.apply_eq_apply
        ⟨fun z ↦ f (x, z), hf.comp (continuous_const.prodMk continuous_id)⟩ y b
      change f (x, y) = f (x, b) at eq
      apply not_iff_not.mp
      change (x, y) ∈ Uᶜ ↔ (x, b) ∈ Uᶜ
      rw [← hfU]
      change f (x, y) = 0 ↔ f (x, b) = 0
      rw [eq]
    refine ⟨_, hv.preimage continuous_fst, ?_, ?_⟩
    · rw [he]
      exact hd.preimage _
    · rw [he, ← preimage_union]
      exact fun p ↦ isOpenMap_fst.preimage_closure_subset_closure_preimage (hc p.1)

/-- A strongly connected first factor preserves cozero complementation. -/
theorem stronglyConnected_prod (hx : StronglyConnectedSpace X) (hy : CozeroComplementedSpace Y) :
    CozeroComplementedSpace (X × Y) :=
  (Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    (prod_stronglyConnected hy hx)

end TopologyByExample.CozeroComplementedSpace
