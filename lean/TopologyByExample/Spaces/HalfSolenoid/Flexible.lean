/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Orbits
public import TopologyByExample.Spaces.ArcFibres.Motion

/-!
# Moving any two points away from the collapsed fibres

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

theorem flexible : Flexible := by
  intro x y hx hy
  obtain ⟨g, hg, h₀, h₁⟩ := ArcFibres.move hx hy
  obtain ⟨u, hu, h⟩ := ArcFibres.lift g hg
  refine ⟨u, hu, fun a ↦ ?_, fun a ↦ ?_⟩
  · rw [h]
    exact ⟨fun he ↦ g.injective (he.trans h₀.symm), fun he ↦ he ▸ h₀⟩
  · rw [h]
    exact ⟨fun he ↦ g.injective (he.trans h₁.symm), fun he ↦ he ▸ h₁⟩

theorem half_homogeneous :
    ∃ x y : Space, (∀ e : Space ≃ₜ Space, e x ≠ y) ∧
      ∀ z : Space, (∃ e : Space ≃ₜ Space, e x = z) ∨ (∃ e : Space ≃ₜ Space, e y = z) :=
  two_orbits flexible

end TopologyByExample.HalfSolenoid
