/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidCountableBouquet
public import Mathlib.Topology.Sequences
import all TopologyByExample.Theorems.RigidRetraction
import all TopologyByExample.Spaces.RigidLocal
import TopologyByExample.Spaces.StarMetrization
import Mathlib.Tactic.TypeStar

/-!
# Sequences in a rigid extension by finite chains

Convergence to a point of the original space lifts along the retraction,
and the added chain points have least open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Attaching finite chains along a dense sequence preserves the Fréchet–Urysohn property. -/
theorem frechet [FrechetUrysohnSpace X] : FrechetUrysohnSpace (Space X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | base x =>
    have hx : x ∈ closure (retract '' A) := mem_closure_image continuous_retract.continuousAt hz
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
    choose v hv he using hu
    refine ⟨v, hv, tendsto_nhds.mpr fun U ho hm ↦ ?_⟩
    apply mem_of_superset (tendsto_nhds.mp ht _ ho.1 hm)
    intro n hn
    apply (specializes_retract (v n)).mem_open ho
    rw [he]
    exact hn
  | node n i =>
    obtain ⟨p, hp, ha⟩ := mem_closure_iff.mp hz _ (open_tail n i)
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
    exact ⟨fun _ ↦ p, fun _ ↦ ha, tendsto_nhds.mpr fun _ ho hi ↦
      univ_mem' fun _ ↦ (specializes_node.mpr hp).mem_open ho hi⟩

end RigidRetraction

/-- The rigid extension of the countable bouquet of circles is Fréchet–Urysohn. -/
theorem RigidCountableBouquet.frechet : FrechetUrysohnSpace RigidCountableBouquet.Space := by
  have := CWComplexes.countableBouquet_frechet
  exact RigidRetraction.frechet

end TopologyByExample
