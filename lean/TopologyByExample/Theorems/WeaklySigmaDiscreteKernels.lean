/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.LayerKernels
import Mathlib.Tactic.TypeStar

/-!
# Discrete kernels from weakly σ-discrete covers

Use each layer to cover the part of the corresponding closed initial
segment the previous choices have missed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every weakly σ-discrete space is a D-space in the sense of van Douwen. -/
theorem WeaklySigmaDiscreteSpace.vanDouwen [WeaklySigmaDiscreteSpace X] : VanDouwenDSpace X := by
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  refine VanDouwenDSpace.of_layers D (fun n ↦ ?_) hc he
  intro N hn
  have : DiscreteTopology (D n) := (hd n).to_subtype
  refine ⟨univ, isClosed_univ, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · exact ⟨inferInstance⟩
  exact mem_iUnion₂.mpr ⟨x, mem_univ x, (hn x).1⟩

end TopologyByExample
