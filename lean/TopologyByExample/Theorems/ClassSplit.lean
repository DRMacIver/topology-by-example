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
# Splitting the first coordinate of a product homeomorphism

If the second coordinate is preserved up to inseparability, restriction
to each layer induces a homeomorphism on the first factor. For a connected
finite second factor these homeomorphisms agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClassSize

/-- A homeomorphism preserving the second coordinate up to inseparability
acts on the first coordinate independently of the second. -/
theorem split {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T0Space X]
    [Finite Y] [ConnectedSpace Y]
    (h : ∀ (e : X × Y ≃ₜ X × Y) (p : X × Y), Inseparable (e p).2 p.2)
    (e : X × Y ≃ₜ X × Y) : ∃ f : X ≃ₜ X, ∀ p : X × Y, (e p).1 = f p.1 := by
  have hinv (g : X × Y ≃ₜ X × Y) (y : Y) (x : X) :
      (g.symm ((g (x, y)).1, y)).1 = x := by
    have hi : Inseparable ((g (x, y)).1, y) (g (x, y)) :=
      (Inseparable.refl _).prod (h g (x, y)).symm
    have he := hi.map g.symm.continuous
    rw [g.symm_apply_apply] at he
    exact (he.map continuous_fst).eq
  let f (y : Y) : X ≃ₜ X :=
    { toFun := fun x ↦ (e (x, y)).1
      invFun := fun x ↦ (e.symm (x, y)).1
      left_inv := hinv e y
      right_inv := hinv e.symm y
      continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
      continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst }
  have he (x : X) (y z : Y) (hyz : y ⤳ z) : f y x = f z x := by
    have h₁ : f y x ⤳ f z x :=
      (((specializes_rfl (x := x)).prod hyz).map e.continuous).fst
    have h₂ : (f y).symm (f z x) ⤳ (f z).symm (f z x) :=
      (((specializes_rfl (x := f z x)).prod hyz).map e.symm.continuous).fst
    rw [Homeomorph.symm_apply_apply] at h₂
    have h₃ := h₂.map (f y).continuous
    rw [Homeomorph.apply_symm_apply] at h₃
    exact (h₁.antisymm h₃).eq
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨f y, fun p ↦ ?_⟩
  let S := {z | f z p.1 = f y p.1}
  have ho : IsOpen S := isOpen_iff_forall_specializes.mpr
    fun a b hab hb ↦ (he p.1 a b hab).trans hb
  have hc : IsClosed S := isOpen_compl_iff.mp <| isOpen_iff_forall_specializes.mpr
    fun a b hab hb ha ↦ hb ((he p.1 a b hab).symm.trans ha)
  have hu : S = univ := IsClopen.eq_univ ⟨hc, ho⟩ ⟨y, rfl⟩
  exact (show p.2 ∈ S by rw [hu]; trivial)

end TopologyByExample.ClassSize
