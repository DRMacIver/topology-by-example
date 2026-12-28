/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Paired

/-!
# The equivalence relation on the ambient space

Collapse images of fibres. Two different images can meet only
at their unique common double point. Thus a class needs at most
one extra identification between different f-values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace PairedFibres

variable {X Y Z : Type*} {f : X → Y} {p : X → Z} (h : PairedFibres f p)

/-- Equality or the identification of two possibly paired fibres. -/
def Rel (p : X → Z) (f : X → Y) (a b : Z) : Prop :=
  a = b ∨ ∃ x y, p x = a ∧ p y = b ∧ Enlarge.Rel f p (f x) (f y)

/-- The setoid for the new quotient. -/
def setoid (h : PairedFibres f p) : Setoid Z where
  r := Rel p f
  iseqv := by
    refine ⟨fun _ ↦ Or.inl rfl, ?_, ?_⟩
    · rintro _ _ (e | ⟨x, y, hx, hy, he⟩)
      · exact Or.inl e.symm
      · exact Or.inr ⟨y, x, hy, hx, symm he⟩
    · rintro a b c h₁ h₂
      rcases h₁ with rfl | ⟨x, y, rfl, rfl, he⟩
      · exact h₂
      rcases h₂ with rfl | ⟨u, v, hu, rfl, he'⟩
      · exact Or.inr ⟨x, y, rfl, rfl, he⟩
      exact Or.inr ⟨x, v, rfl, rfl, h.trans he
        (h.trans (Or.inr ⟨y, u, rfl, rfl, hu.symm⟩) he')⟩

/-- The ambient quotient by the new relation. -/
abbrev Target (h : PairedFibres f p) := Quotient h.setoid

/-- The ambient projection. -/
def collapse (h : PairedFibres f p) : Z → h.Target := Quotient.mk _

theorem eq_iff {a b : Z} : h.collapse a = h.collapse b ↔ Rel p f a b := Quotient.eq

theorem original (x y : X) :
    h.collapse (p x) = h.collapse (p y) ↔ Enlarge.Rel f p (f x) (f y) := by
  rw [h.eq_iff]
  constructor
  · rintro (e | ⟨u, v, hu, hv, he⟩)
    · exact Or.inr ⟨x, y, rfl, rfl, e⟩
    exact h.trans (Or.inr ⟨x, u, rfl, rfl, hu.symm⟩)
      (h.trans he (Or.inr ⟨v, y, rfl, rfl, hv⟩))
  exact fun he ↦ Or.inr ⟨x, y, rfl, rfl, he⟩

theorem outside {z : Z} (hz : z ∉ range p) : h.collapse ⁻¹' {h.collapse z} = {z} := by
  ext a
  rw [mem_preimage, mem_singleton_iff, h.eq_iff, mem_singleton_iff]
  exact ⟨fun he ↦ he.elim id fun ⟨_, y, _, hy, _⟩ ↦ (hz ⟨y, hy⟩).elim, Or.inl⟩

theorem fibre (x : X) :
    h.collapse ⁻¹' {h.collapse (p x)} = p '' {u | Enlarge.Rel f p (f x) (f u)} := by
  ext z
  rw [mem_preimage, mem_singleton_iff, eq_comm]
  constructor
  · intro he
    obtain ⟨u, rfl⟩ : z ∈ range p := by
      rcases (h.eq_iff.mp he) with e | ⟨_, y, _, hy, _⟩
      · exact ⟨x, e⟩
      · exact ⟨y, hy⟩
    exact ⟨u, (h.original x u).mp he, rfl⟩
  · rintro ⟨u, hu, rfl⟩
    exact (h.original x u).mpr hu

end PairedFibres

end TopologyByExample.CellLike
