/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertTorus.Manifold
public import TopologyByExample.Spaces.SeifertTorus.Homology
public import TopologyByExample.Theorems.TwistedTorus.Trivialize

/-!
# The six-torus bundle and its local product structure

The bundle over the eighty-vertex order complex has a nine-dimensional
aspherical total space. Its first integral homology vanishes, and its
second integral homology contains a class of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SeifertTorus

open FinitePoset.SmallOrders TwistedTorus

/-- The total space is locally a product over the base with six circles. -/
theorem torus_bundle :
    ∃ p : Space → Seifert.Space, Continuous p ∧ Function.Surjective p ∧
      ∀ x, ∃ V : Set Seifert.Space, IsOpen V ∧ x ∈ V ∧
        ∃ h : ↥(p ⁻¹' V) ≃ₜ (V × Torus 6), ∀ z, (h z).1.val = p z.val :=
  ⟨projection action baseCover, projection_continuous _ _, projection_onto _ _,
    trivialize (n := 6) action baseCover⟩

/-- At every point the fundamental group is the indicated semidirect product. -/
theorem fundamental_group (x : Space) : Nonempty (Deck action ≃* FundamentalGroup Space x) := by
  have := pathConnected
  exact ⟨fundamental.trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ _)⟩

end TopologyByExample.SeifertTorus
