/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Isolated
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleMaps

/-!
# The fixed pole and homeomorphism orbits in the Ostaszewski example

The compact open patches in the original countable levels provide
the local bounds needed for the regular open kernels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

open Invariance

theorem small : ∀ x : OstaszewskiSpace h, ∃ U ∈ 𝓝 x, (closure U).Countable := by
  intro x
  refine ⟨(patches h).patch x, ((patches h).open_patch x).mem_nhds ((patches h).mem x), ?_⟩
  rw [((patches h).compact x).isClosed.closure_eq]
  exact (patches h).countable x

theorem common : ∃ y : Space h, ∀ e : Space h ≃ₜ Space h, e y = y :=
  ⟨_, fixed (layout h) (patches h).layout_basis (nonleaves h) (small h)⟩

theorem fixed_point : HomeomorphismFixedPointProperty (Space h) := by
  obtain ⟨y, hy⟩ := common h
  exact ⟨fun e ↦ ⟨y, hy e⟩⟩

theorem orbits : ¬Countable (Quotient (homeoOrbitSetoid (Space h))) := by
  have := hereditary h
  have : CountableSpread (Space h) := countableSpread_of_hereditarilySeparable
  exact many_orbits (layout h) (patches h).layout_basis (nonleaves h) (small h)

theorem not_finite : ¬FinitelyManyOrbitsSpace (Space h) := by
  intro hf
  have := hf.out
  exact orbits h inferInstance

end Example

end TopologyByExample.HalfLineBridges
