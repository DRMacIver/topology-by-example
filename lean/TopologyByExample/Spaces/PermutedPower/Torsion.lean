/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Split
public import TopologyByExample.Theorems.TriangleGroups.ProductClass
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Order two in degree five of the permuted power bundle

Cross the nonzero class in degree one of the marked cover with a
generator of fourth homology of the manifold. Projection kills this
class, so the transfer detects its image after insertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- The marked cover has fundamental group the letter stabilizer and
supplies a fifth homology class killed by projection. -/
theorem markedClass :
    (∀ x : Marked, Nonempty (K ≃* FundamentalGroup Marked x)) ∧
    ∃ z : SingularHomology ℤ (Marked × M) 5, z ≠ 0 ∧ (2 : ℤ) • z = 0 ∧
      singularHomologyMap ℤ (ContinuousMap.fst : C(Marked × M, Marked)) 5 z = 0 := by
  have := marked_connected
  obtain ⟨x⟩ := marked_connected.nonempty
  exact ⟨fun y ↦ ⟨markedGroup y⟩, productClass x (markedGroup x)⟩

/-- Integral fifth homology contains an element of order two. -/
theorem fifth : ∃ z : SingularHomology ℤ Space 5, z ≠ 0 ∧ (2 : ℤ) • z = 0 := by
  obtain ⟨m⟩ := PairedPlanes.nonempty
  obtain ⟨z, hz, ht, hk⟩ := markedClass.2
  refine ⟨singularHomologyMap ℤ (insertion m) 5 z, insertion_ne_zero ℤ m hz hk, ?_⟩
  rw [two_zsmul] at ht ⊢
  rw [← map_add, ht, map_zero]

assert_standard_axioms markedClass
assert_standard_axioms fifth

end TopologyByExample.TriangleGroups.PermutedPower
