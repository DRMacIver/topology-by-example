/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SwappedPair.Resolution
public import TopologyByExample.Theorems.AsphericalComparison
import all TopologyByExample.Theorems.AsphericalComparison

/-!
# Torsion detected by a swapped pair in the fundamental group

Marked singular chains of an aspherical space give a free resolution,
and taking orbits recovers the singular chains. The alternating filling
therefore yields a nonzero integral homology class killed by two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SwappedPair

open CWComplexes CWComplexes.CyclicChains Copies.Comparison

universe u

variable {G X : Type u} [Group G] [TopologicalSpace X] [PathConnectedSpace X]
  [AsphericalSpace X] (D : SwappedPair G)

include D

/-- A swapped pair in the fundamental group detected by a two-cocycle
gives a nonzero integral class of order two. -/
theorem homology_torsion (x : X) (e : G ≃* FundamentalGroup X x) :
    ∃ z : SingularHomology ℤ X 2, z ≠ 0 ∧ 2 • z = 0 := by
  apply AveragedCones.of_marked_chains x e
  intro A _ _ d dd de h₀ hp π onto orb proj
  obtain ⟨H, -, hk⟩ := presentation G A d 1 π onto orb proj
  obtain ⟨p, -⟩ := onto 0 (ContinuousMap.const _ x)
  obtain ⟨z, hz, hn, ht⟩ := D.resolution_torsion A d dd de h₀ hp p
  let v : cycles G A d 1 := ⟨z, hz⟩
  refine ⟨H v, fun h ↦ hn ((hk v).mp h), ?_⟩
  rw [← map_nsmul, hk]
  exact ht

/-- An aspherical space with a detected swapped pair cannot have
torsion-free homology. -/
theorem not_torsionFreeHomology (x : X) (e : G ≃* FundamentalGroup X x) :
    ¬TorsionFreeHomologySpace X := by
  intro h
  obtain ⟨z, hn, ht⟩ := D.homology_torsion x e
  exact hn (h.out 2 z 2 (by decide) ht)

end TopologyByExample.SwappedPair
