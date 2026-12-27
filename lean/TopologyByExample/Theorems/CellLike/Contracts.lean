/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval

/-!
# Contraction of a map inside a prescribed set

A single formulation works for the bonding maps of the sections
of the closed relation and for contraction of an embedded set
in a neighborhood.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A homotopy to a constant through maps into S. -/
def ContractsWithin (f : X → Y) (S : Set Y) : Prop :=
  ∃ (p : Y) (H : X × I → Y), p ∈ S ∧ Continuous H ∧ (∀ z, H z ∈ S) ∧
    (∀ x, H (x, 0) = f x) ∧ (∀ x, H (x, 1) = p)

namespace ContractsWithin

variable {f : X → Y} {S : Set Y}

theorem pre (h : ContractsWithin f S) {g : Z → X} (hg : Continuous g) :
    ContractsWithin (f ∘ g) S := by
  obtain ⟨p, H, hp, hc, hs, h₀, h₁⟩ := h
  exact ⟨p, fun z ↦ H (g z.1, z.2), hp,
    hc.comp ((hg.comp continuous_fst).prodMk continuous_snd),
    fun _ ↦ hs _, fun _ ↦ h₀ _, fun _ ↦ h₁ _⟩

theorem post (h : ContractsWithin f S) {g : Y → Z} {T : Set Z}
    (hg : Continuous g) (ht : Set.MapsTo g S T) : ContractsWithin (g ∘ f) T := by
  obtain ⟨p, H, hp, hc, hs, h₀, h₁⟩ := h
  exact ⟨g p, g ∘ H, ht hp, hg.comp hc, fun z ↦ ht (hs z),
    fun x ↦ congrArg g (h₀ x), fun x ↦ congrArg g (h₁ x)⟩

end ContractsWithin

end TopologyByExample.CellLike
