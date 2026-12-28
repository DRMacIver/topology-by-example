/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Compactum

/-!
# Enlarging the source of a cell-like map

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace Function

namespace Enlarge

variable {X Y Z : Type*} {e : X → Z} {f : X → Y}

/-- Collapse the given fibres in the ambient space, keeping everything else separate. -/
def Rel (e : X → Z) (f : X → Y) (a b : Z) : Prop :=
  a = b ∨ ∃ x y, e x = a ∧ e y = b ∧ f x = f y

/-- The quotient relation of the enlarged map. -/
def setoid (he : Injective e) (f : X → Y) : Setoid Z where
  r := Rel e f
  iseqv := by
    refine ⟨fun _ ↦ Or.inl rfl, ?_, ?_⟩
    · rintro _ _ (h | ⟨x, y, hx, hy, h⟩)
      · exact Or.inl h.symm
      · exact Or.inr ⟨y, x, hy, hx, h.symm⟩
    · rintro a b c h k
      rcases h with rfl | ⟨x, y, hx, hy, h⟩
      · exact k
      rcases k with rfl | ⟨u, v, hu, hv, k⟩
      · exact Or.inr ⟨x, y, hx, hy, h⟩
      have heq := he (hy.trans hu.symm)
      exact Or.inr ⟨x, v, hx, hv, h.trans ((congrArg f heq).trans k)⟩

/-- The ambient space with just the original fibres identified. -/
abbrev Target (he : Injective e) (f : X → Y) := Quotient (setoid he f)

/-- The map on the enlarged domain. -/
def collapse (he : Injective e) (f : X → Y) : Z → Target he f := Quotient.mk _

theorem eq_iff {he : Injective e} {a b : Z} : collapse he f a = collapse he f b ↔ Rel e f a b :=
  Quotient.eq

theorem original (he : Injective e) (x y : X) :
    collapse he f (e x) = collapse he f (e y) ↔ f x = f y := by
  rw [eq_iff]
  constructor
  · rintro (h | ⟨u, v, hu, hv, h⟩)
    · exact congrArg f (he h)
    · rwa [he hu, he hv] at h
  exact fun h ↦ Or.inr ⟨x, y, rfl, rfl, h⟩

theorem original_fibre (he : Injective e) (x : X) :
    collapse he f ⁻¹' {collapse he f (e x)} = e '' (f ⁻¹' {f x}) := by
  ext z
  rw [mem_preimage, mem_singleton_iff, eq_iff]
  constructor
  · rintro (rfl | ⟨y, w, rfl, hw, h⟩)
    · exact ⟨x, rfl, rfl⟩
    · exact ⟨y, h.trans (congrArg f (he hw)), rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact Or.inr ⟨y, x, rfl, rfl, hy⟩

theorem outside_fibre (he : Injective e) {z : Z} (hz : z ∉ range e) :
    collapse he f ⁻¹' {collapse he f z} = {z} := by
  ext a
  rw [mem_preimage, mem_singleton_iff, eq_iff, mem_singleton_iff]
  exact ⟨fun h ↦ h.elim id fun ⟨_, y, _, hy, _⟩ ↦ (hz ⟨y, hy⟩).elim, Or.inl⟩

end Enlarge

end TopologyByExample.CellLike
