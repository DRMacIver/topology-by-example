/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Obstructions
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Descent

/-!
# Decomposition questions for homogeneous indecomposable curves

A graph quotient over a generic base admits two independent circle maps.
This rules out both solenoids and tree-like continua. An open and closed
surjection with tree-like fibers would pass dependence of circle maps up
from the solenoid quotient, giving the same contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit1GeneralContinuaAlgCp

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {X : Type} [TopologicalSpace X]
  [T2Space X] [CompactSpace X]

/-- No open and closed surjection to a solenoid can have all fibers tree-like. -/
theorem no_decomposition (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    {Y : Type} [TopologicalSpace Y] (p : X → Y) (hy : PearlTopologyProceedings1.IsSolenoid Y)
    (hp : Continuous p) (ho : IsOpenMap p) (hcl : IsClosedMap p) (hs : Surjective p)
    (ht : ∀ y, IsTreeLikeContinuum ↥(p ⁻¹' {y})) : False := by
  have : T2Space Y := by
    obtain ⟨m, -, ⟨e⟩⟩ := hy
    exact e.symm.t2Space
  exact C.not_dependent hT h0 q hq he
    (dependent_of_pullback p hp (lift_through p hp ho hcl hs ht) (dependent_of_solenoid hy))

/-- The three formulations of Rogers's decomposition question all have negative
answers in the presence of this homogeneous indecomposable graph quotient. -/
theorem no_solenoid_decompositions (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    (hc : IsMetricContinuum X) (hh : IsHomogeneousSpace X) (hi : IsIndecomposableContinuum X)
    (h1 : CoveringDimLe 1 X) (hz : ¬CoveringDimLe 0 X) :
    (¬RogersHomogeneousIndecomposableCurveSolenoidDecomposition) ∧
    (¬PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient) ∧
    (¬PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp) := by
  have hcy := C.essential hT h0 q hq he
  have hns := C.not_solenoid hT h0 q hq he
  have hnt : ¬IsTreeLikeContinuum X := by
    intro ht
    obtain ⟨f, hf, hn⟩ := C.without_angle hT h0 q hq he
    exact hn (tree_cover_lift X ht f hf)
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨m, p, hm, ⟨-, hp, ho, hcl, hs, -⟩, ht⟩ := h X hc h1 hz hh hi hcy hns
    exact C.no_decomposition hT h0 q hq he p ⟨m, hm, ⟨Homeomorph.refl _⟩⟩ hp ho hcl hs
      (fun y ↦ (ht y).1)
  · rcases h X hc hi hh h1 hz hcy with h | ⟨m, p, hm, ⟨-, hp, ho, hcl, hs, -⟩, ht⟩
    · exact hns h
    · exact C.no_decomposition hT h0 q hq he p ⟨m, hm, ⟨Homeomorph.refl _⟩⟩ hp ho hcl hs
        (fun y ↦ (ht y).1)
  · obtain ⟨Y, _, p, hy, hp, ho, hcl, hs, ht⟩ := h X hc h1 hz hi hh hnt hns
    exact C.no_decomposition hT h0 q hq he p hy hp ho hcl hs ht

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
