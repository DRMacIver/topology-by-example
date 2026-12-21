/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Connected.Clopen

/-!
# Splitting on a single layer

If the second coordinate is preserved up to inseparability, the first
coordinates on two layers related by specialisation are inseparable.
Over a finite connected factor this extends to all layers. A single
layer where the projected maps are inverses then suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClassSize

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The inverse projected onto a layer recovers the original first
coordinate up to inseparability. -/
theorem layer_inverse
    (h : ∀ (e : X × Y ≃ₜ X × Y) (p : X × Y), Inseparable (e p).2 p.2)
    (g : X × Y ≃ₜ X × Y) (x : X) (y : Y) :
    Inseparable (g.symm ((g (x, y)).1, y)).1 x := by
  have hi : Inseparable ((g (x, y)).1, y) (g (x, y)) :=
    (Inseparable.refl _).prod (h g (x, y)).symm
  have he := hi.map g.symm.continuous
  rw [g.symm_apply_apply] at he
  exact he.map continuous_fst

variable [Finite Y] [ConnectedSpace Y]

/-- A layer on which projected inverses are exact determines the action
on all layers up to inseparability. -/
theorem split_of_layer_inverse
    (h : ∀ (e : X × Y ≃ₜ X × Y) (p : X × Y), Inseparable (e p).2 p.2)
    (b : Y) (hb : ∀ (g : X × Y ≃ₜ X × Y) (x : X), (g.symm ((g (x, b)).1, b)).1 = x)
    (e : X × Y ≃ₜ X × Y) :
    ∃ f : X ≃ₜ X, ∀ p : X × Y, Inseparable (e p) (f p.1, p.2) := by
  let F (g : X × Y ≃ₜ X × Y) (y : Y) : C(X, X) :=
    ⟨fun x ↦ (g (x, y)).1, (g.continuous.comp (continuous_id.prodMk continuous_const)).fst⟩
  have he (x : X) (y z : Y) (hyz : y ⤳ z) : Inseparable (F e y x) (F e z x) := by
    have h₁ : F e y x ⤳ F e z x :=
      (((specializes_rfl (x := x)).prod hyz).map e.continuous).fst
    have h₂ : F e.symm y (F e z x) ⤳ F e.symm z (F e z x) :=
      (((specializes_rfl (x := F e z x)).prod hyz).map e.symm.continuous).fst
    have h₃ : F e.symm y (F e z x) ⤳ x := h₂.trans (layer_inverse h e x z).specializes
    exact h₁.antisymm ((layer_inverse h e.symm (F e z x) y).specializes'.trans
      (h₃.map (F e y).continuous))
  let f : X ≃ₜ X :=
    { toFun := F e b
      invFun := F e.symm b
      left_inv := hb e
      right_inv := hb e.symm
      continuous_toFun := (F e b).continuous
      continuous_invFun := (F e.symm b).continuous }
  refine ⟨f, fun p ↦ ?_⟩
  let S := {z | Inseparable (F e z p.1) (F e b p.1)}
  have ho : IsOpen S := isOpen_iff_forall_specializes.mpr
    fun a c hac hc ↦ (he p.1 a c hac).trans hc
  have hc : IsClosed S := isOpen_compl_iff.mp <| isOpen_iff_forall_specializes.mpr
    fun a c hac hc ha ↦ hc ((he p.1 a c hac).symm.trans ha)
  have hu : S = univ := IsClopen.eq_univ ⟨hc, ho⟩ ⟨b, Inseparable.refl _⟩
  have hp : Inseparable (F e p.2 p.1) (F e b p.1) := show p.2 ∈ S by rw [hu]; trivial
  exact hp.prod (h e p)

/-- A singleton inseparability class in the second factor provides a layer
preserved exactly, with no separation assumption on the first factor. -/
theorem split_layer (hy : ∃ y : Y, ∀ z : Y, Inseparable z y → z = y)
    (h : ∀ (e : X × Y ≃ₜ X × Y) (p : X × Y), Inseparable (e p).2 p.2)
    (e : X × Y ≃ₜ X × Y) :
    ∃ f : X ≃ₜ X, ∀ p : X × Y, Inseparable (e p) (f p.1, p.2) := by
  obtain ⟨b, hb⟩ := hy
  refine split_of_layer_inverse h b (fun g x ↦ ?_) e
  have he : ((g (x, b)).1, b) = g (x, b) := Prod.ext rfl (hb _ (h g (x, b))).symm
  rw [he, g.symm_apply_apply]

end TopologyByExample.ClassSize
