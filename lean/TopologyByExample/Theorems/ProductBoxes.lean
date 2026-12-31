/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Cover
public import TopologyByExample.Theorems.ProductStages
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Open sets determined by initial coordinates

An open set saturated at a stage has a basis of boxes supported below the stage.
At a successor stage we may instead separate off the last coordinate and keep the
open neighbourhood in the earlier coordinates arbitrary.

The original arguments were written by Gemini (Google's AI model) and Codex
(OpenAI's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ProductStages

variable {ι F : Type*} [Preorder ι] {α : ι}

theorem satBelow_preimage (α : ι) (U : Set (Iio α → F)) :
    SatBelow α (proj α ⁻¹' U) := by
  intro x y h
  simp only [mem_preimage, agree_iff_proj_eq.mp h]

variable [TopologicalSpace F]

theorem isOpenMap_proj (α : ι) : IsOpenMap (proj (F := F) α) := by
  classical
  exact isOpenMap_fst.comp
    (Homeomorph.piEquivPiSubtypeProd (· ∈ Iio α) (fun _ : ι ↦ F)).isOpenMap

theorem isOpen_box (I : Finset (Iio α)) (u : Iio α → Set F) (hu : ∀ ξ ∈ I, IsOpen (u ξ)) :
    IsOpen {y : ι → F | ∀ ξ ∈ I, y ξ.val ∈ u ξ} :=
  (isOpen_set_pi (s := u) I.finite_toSet hu).preimage (continuous_proj α)

/-- A finite box contained in an open set may be chosen below its stage of saturation. -/
theorem exists_box_below {x : ι → F} {U : Set (ι → F)}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ (I : Finset (Iio α)) (u : Iio α → Set F),
      (∀ ξ ∈ I, IsOpen (u ξ) ∧ x ξ.val ∈ u ξ) ∧
      {y : ι → F | ∀ ξ ∈ I, y ξ.val ∈ u ξ} ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.mp (isOpenMap_proj α U hUo) (proj α x) ⟨x, hxU, rfl⟩
  refine ⟨I, u, hu, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := hIu (show proj α y ∈ (I : Set (Iio α)).pi u from hy)
  exact (hUsat (agree_iff_proj_eq.mpr he)).mp hz

/-- At a successor, split a neighbourhood into an earlier neighbourhood and a condition on the
one new coordinate. -/
theorem exists_split_box_below {κ : Type*} [LinearOrder κ] {γ β : κ}
    (hγβ : CovBy γ β) {w : κ → F} {U : Set (κ → F)}
    (hUo : IsOpen U) (hUsat : SatBelow β U) (hwU : w ∈ U) :
    ∃ (A : Set (κ → F)) (B : Set F),
      IsOpen A ∧ SatBelow γ A ∧ w ∈ A ∧ IsOpen B ∧ w γ ∈ B ∧
      ∀ z : κ → F, z ∈ A → z γ ∈ B → z ∈ U := by
  let glue (p : (Iio γ → F) × F) (ξ : κ) := if h : ξ < γ then p.1 ⟨ξ, h⟩ else p.2
  have hcont : Continuous glue := by
    refine continuous_pi fun ξ ↦ ?_
    by_cases h : ξ < γ
    · simp only [glue, dite_eq_left h]
      exact (continuous_apply _).comp continuous_fst
    · simp only [glue, dite_eq_right h]
      exact continuous_snd
  have hagree (z : κ → F) : Agree β (glue (proj γ z, z γ)) z := by
    intro ξ hξ
    rcases (hγβ.le_of_lt hξ).lt_or_eq with h | rfl
    · exact dite_eq_left h
    · exact dite_eq_right (lt_irrefl _)
  obtain ⟨A, B, hAo, hBo, hwA, hwB, hsub⟩ :=
    isOpen_prod_iff.mp (hUo.preimage hcont) (proj γ w) (w γ) ((hUsat (hagree w)).mpr hwU)
  exact ⟨proj γ ⁻¹' A, B, hAo.preimage (continuous_proj γ), satBelow_preimage γ A, hwA,
    hBo, hwB, fun z hz hv ↦ (hUsat (hagree z)).mp (hsub ⟨hz, hv⟩)⟩

end TopologyByExample.ProductStages
