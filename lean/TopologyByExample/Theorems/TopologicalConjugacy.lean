/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Function.Conjugate
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Connected.Clopen

/-!
# Topological conjugacy in families

Two self-maps, possibly on different spaces, are topologically
conjugate if a homeomorphism intertwines them. We give a local to
global principle allowing the phase space to vary with the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → X} {g : Y → Y} {h : Z → Z}

/-- A topological conjugacy of two maps is a homeomorphism
intertwining the actions. -/
def TopologicallyConjugate (f : X → X) (g : Y → Y) : Prop :=
  ∃ e : X ≃ₜ Y, Semiconj e f g

namespace TopologicallyConjugate

/-- Conjugacy includes a homeomorphism of the underlying spaces. -/
theorem nonempty_homeomorph (h : TopologicallyConjugate f g) : Nonempty (X ≃ₜ Y) :=
  ⟨h.choose⟩

/-- Identity conjugacy. -/
@[refl]
theorem refl (f : X → X) : TopologicallyConjugate f f :=
  ⟨Homeomorph.refl X, fun _ ↦ rfl⟩

/-- The inverse homeomorphism conjugates in the opposite direction. -/
@[symm]
theorem symm (h : TopologicallyConjugate f g) : TopologicallyConjugate g f := by
  obtain ⟨e, he⟩ := h
  refine ⟨e.symm, fun y ↦ e.injective ?_⟩
  rw [e.apply_symm_apply, he.eq, e.apply_symm_apply]

/-- Transitivity by composition. -/
theorem trans (h₁ : TopologicallyConjugate f g) (h₂ : TopologicallyConjugate g h) :
    TopologicallyConjugate f h := by
  obtain ⟨e, he⟩ := h₁
  obtain ⟨d, hd⟩ := h₂
  exact ⟨e.trans d, fun x ↦ (congrArg d (he x)).trans (hd _)⟩

/-- Local constancy of the conjugacy class along a preconnected
parameter set gives conjugate systems at any two of its points. -/
theorem of_isPreconnected {P : Type*} [TopologicalSpace P] {A : Set P}
    {T : P → Type*} [∀ b, TopologicalSpace (T b)] {F : ∀ b, T b → T b}
    (ha : IsPreconnected A)
    (hl : ∀ b ∈ A, ∀ᶠ d in 𝓝[A] b, TopologicallyConjugate (F b) (F d))
    {c d : P} (hc : c ∈ A) (hd : d ∈ A) : TopologicallyConjugate (F c) (F d) :=
  ha.induction₂ (fun b e ↦ TopologicallyConjugate (F b) (F e)) hl
    (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂) (fun _ _ _ _ h ↦ h.symm) hc hd

end TopologicallyConjugate

end TopologyByExample
