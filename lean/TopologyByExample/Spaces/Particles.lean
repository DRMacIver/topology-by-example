/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticleLoops
public import TopologyByExample.Spaces.ParticleMul
public import TopologyByExample.Spaces.ParticleOrder
public import TopologyByExample.Spaces.ParticlePaths
public import TopologyByExample.Theorems.GridProperties

/-!
# Configurations of live and frozen particles

The specialization order supplies fixed points, whereas motion of a
label supplies an essential loop. Multiplication moves two families of
particles into complementary sets of positions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Particles

/-- A nonempty configuration differs from the empty one. -/
instance : Nontrivial Space := by
  let p : Pt := ⟨Classical.arbitrary Pos, 0⟩
  let x : Space := ⟨{p}, ∅, empty_subset _, by simp⟩
  exact ⟨x, empty, fun h ↦ (show p ∉ empty.all from notMem_empty _) (h ▸
    (show p ∈ x.all from mem_singleton _))⟩

/-- The configuration order has the fixed-point property. -/
theorem fixed : FixedPointProperty Space := fixedPointProperty specializes

/-- Real-valued continuous maps are constant. -/
theorem strong : StronglyConnectedSpace Space :=
  ⟨fun f ↦ constant specializes f.continuous⟩

end TopologyByExample.Particles
