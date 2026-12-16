/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# Countable extent as a cardinal bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

/-- The normalized extent is countable exactly when every uncountable subset
has an accumulation point. -/
theorem extent_eq_aleph0_iff {X : Type u} [TopologicalSpace X] :
    extent X = ℵ₀ ↔ ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rw [countableExtent_iff, le_antisymm_iff, and_iff_left (aleph0_le_extent X)]
  constructor
  · intro h s hc hd
    have hb : BddAbove {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ #D = κ} :=
      ⟨#X, by rintro _ ⟨D, _, _, rfl⟩; exact mk_set_le D⟩
    apply le_aleph0_iff_set_countable.mp
    exact (le_csSup hb ⟨s, hc, isDiscrete_iff_discreteTopology.mp hd, rfl⟩).trans
      ((le_max_right _ _).trans h)
  · intro h
    refine max_le le_rfl (csSup_le ⟨0, ∅, isClosed_empty, inferInstance, by simp⟩ ?_)
    rintro _ ⟨D, hc, hd, rfl⟩
    exact le_aleph0_iff_set_countable.mpr (h D hc (isDiscrete_iff_discreteTopology.mpr hd))

end TopologyByExample.Cardinals
