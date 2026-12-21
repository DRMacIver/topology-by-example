/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadOrder
public import TopologyByExample.Spaces.BeadProfile
import all TopologyByExample.Spaces.BeadVanish
import TopologyByExample.Theorems.AsphericalPointUnion
import TopologyByExample.Theorems.CompactLoopTorsion
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Finite subchains as tests for homotopy groups

Each finite interval of blocks is aspherical if the original finite T₀
space is aspherical and path connected. Every compact set lies in one
such interval. This also tests torsion in the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.BeadChain

variable {X : Type} (p : X) [TopologicalSpace X] [Finite X]

omit [TopologicalSpace X] in
private theorem finite_block (i : ℤ) : (block p i).Finite :=
  ((finite_range _).insert _).insert _

omit [TopologicalSpace X] in
private theorem finite_region (a : ℤ) (k : ℕ) : (region p a k).Finite :=
  (finite_Icc _ _).biUnion fun i _ ↦ finite_block p i

variable [T0Space X] [PathConnectedSpace X] [AsphericalSpace X]

private theorem aspherical_region (a : ℤ) (k : ℕ) :
    PathConnectedSpace (region p a k) ∧ AsphericalSpace (region p a k) := by
  have := t0 p
  induction k with
  | zero =>
    rw [show region p a 0 = block p a by simp [region]]
    exact aspherical_block p a
  | succ k ih =>
    rw [region_succ]
    obtain ⟨hp, ha⟩ := aspherical_block p (a + k + 1)
    exact aspherical_point_union (isOpen_biUnion fun i _ ↦ open_block p i)
      (open_block p _) (overlap p a k) (finite_region p a k) (finite_block p _) ih.1 hp ih.2 ha

/-- Test a based sphere on a finite interval of blocks. -/
theorem aspherical : AsphericalSpace (BeadChain p) := by
  apply aspherical_of_compact_support
  intro K hk
  obtain ⟨a, k, h⟩ := compact_region p K hk
  exact ⟨_, h, (aspherical_region p a k).2⟩

/-- Test a loop and a nullhomotopy of its power within one finite interval. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (BeadChain p) := by
  have := t0 p
  apply torsionFree_of_compact_support
  intro K hk
  obtain ⟨a, k, h⟩ := compact_region p K hk
  have := (finite_region p a k).to_subtype
  have := (aspherical_region p a k).2
  exact ⟨_, h, FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical⟩

end TopologyByExample.BeadChain
