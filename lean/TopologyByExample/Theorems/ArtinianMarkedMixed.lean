/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedInfinite
public import TopologyByExample.Theorems.ArtinianSumActions

/-!
# Distinguishing summands by open singletons

Every nonempty open subset of an Artinian T₀ space contains an isolated
point, so it cannot exchange an open piece with a space without isolated
points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- If one summand has no isolated points and the other is Artinian and
T₀, every homeomorphism preserves the two summands. -/
theorem sum_invariant_of_no_isolated [ArtinianSpace Y] [T0Space Y]
    (hn : ¬HasIsolatedPoint X) :
    ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl := by
  have keep (e : X ⊕ Y ≃ₜ X ⊕ Y) (x : X) : e (Sum.inl x) ∈ range Sum.inl := by
    cases hx : e (Sum.inl x) with
    | inl z => exact mem_range_self z
    | inr y =>
      obtain ⟨z, hz, hzy⟩ := MarkedFibres.InfiniteBase.isolated y
      have hm : Sum.inr z ∈ e '' range Sum.inl :=
        (hzy.map continuous_inr).mem_open (e.isOpenMap _ isOpen_range_inl)
          ⟨_, mem_range_self x, hx⟩
      obtain ⟨_, ⟨w, rfl⟩, hw⟩ := hm
      have ho : IsOpen ({Sum.inr z} : Set (X ⊕ Y)) := by
        simpa using (isOpenMap_inr (X := X)) _ hz
      have hh := ho.preimage (e.continuous.comp continuous_inl)
      rw [show (e ∘ Sum.inl) ⁻¹' {Sum.inr z} = {w} by ext t; simp [← hw]] at hh
      exact (hn ⟨w, hh⟩).elim
  intro e
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact keep e x
  rintro _ ⟨x, rfl⟩
  exact ⟨_, keep e.symm x, e.apply_symm_apply _⟩

end TopologyByExample.HomeoGroups
