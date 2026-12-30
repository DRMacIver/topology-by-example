/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Basic
public import TopologyByExample.Theorems.OrderedCantorPairs.Homogeneous
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphisms of the base and the two transitive parts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Apply a base homeomorphism to the two endpoints. -/
def Edge.map (f : X ≃ₜ X) (e : Edge X) : Edge X :=
  ⟨f e.left, f e.right, f.injective.ne e.ne⟩

namespace Extension

/-- Lift a base homeomorphism to both kinds of points. -/
def lift (f : X ≃ₜ X) : Extension X → Extension X
  | base x => base (f x)
  | tip e => tip (e.map f)

theorem undo (f : X ≃ₜ X) : LeftInverse (lift f.symm) (lift f) := by
  rintro (x | ⟨x, y, h⟩) <;> simp [lift, Edge.map]

theorem continuous_lift (f : X ≃ₜ X) : Continuous (lift f) := by
  apply continuous_def.mpr
  intro U ho
  obtain ⟨hb, ht⟩ := (open_iff _).mp ho
  refine (open_iff _).mpr ⟨hb.preimage f.continuous, fun e he ↦ ?_⟩
  have h := ht (e.map f) he
  have hf (x : X) : Tendsto f (𝓝[≠] x) (𝓝[≠] f x) := (f.map_punctured_nhds_eq x).le
  exact ⟨hf _ h.1, hf _ h.2⟩

/-- The lifted homeomorphism. -/
def homeo (f : X ≃ₜ X) : Extension X ≃ₜ Extension X :=
  ⟨⟨lift f, lift f.symm, undo f, undo f.symm⟩, continuous_lift f, continuous_lift f.symm⟩

theorem homeo_preserves (f : X ≃ₜ X) (z : Extension X) :
    homeo f z ∈ range tip ↔ z ∈ range tip := by
  change lift f z ∈ range tip ↔ _
  cases z <;> simp [lift]

/-- Strong 2-homogeneity on the base suffices to move any old point
to any other, and any added point to any other. -/
theorem two_parts (h : StronglyTwoHomogeneousSpace X) : Layer.TwoParts (range (@tip X)) := by
  rintro (x | e) (y | d) hm
  · by_cases he : x = y
    · subst y
      exact ⟨Homeomorph.refl _, rfl, fun _ ↦ Iff.rfl⟩
    obtain ⟨f, hf, -⟩ := h.out x y y x he (Ne.symm he)
    exact ⟨homeo f, congrArg base hf, homeo_preserves f⟩
  · simp at hm
  · simp at hm
  obtain ⟨f, ha, hb⟩ := h.out e.left e.right d.left d.right e.ne d.ne
  refine ⟨homeo f, congrArg tip ?_, homeo_preserves f⟩
  simp [Edge.map, ha, hb]

end Extension

end TopologyByExample.OrderedCantorPairs
