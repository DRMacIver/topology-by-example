/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Nesting
public import TopologyByExample.Spaces.ArcFibres.Terminal
public import TopologyByExample.Spaces.ArcFibres.Chainable

/-!
# A continuous interval of nondegenerate terminal pseudo-arcs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open SnakeDg FibreInterpolation OpenProblems.Solutions.PseudoArcExtension

/-- The compact level as a point of the hyperspace. -/
def part (t : I) : NonemptyCompacts Space :=
  ⟨⟨level t, compact_level t⟩, (level_connected t).nonempty⟩

attribute [local instance] TopologicalSpace.vietoris in
theorem continuous_part : Continuous part := by
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.mpr
  have he (U : Set Space) : (fun t ↦ (part t : Set Space)) ⁻¹' U.powerset =
      (height '' Uᶜ)ᶜ := by
    ext t
    change (level t ⊆ U) ↔ _
    exact ⟨fun h ⟨x, hx, he⟩ ↦ hx (h he),
      fun h x hx ↦ Classical.byContradiction fun h' ↦ h ⟨x, h', hx⟩⟩
  exact vietoris.continuous_iff.mpr ⟨fun U hu ↦ (he U).symm ▸
    (height_continuous.isClosedMap _ hu.isClosed_compl).isOpen_compl, fun U hu ↦
    (he U).symm ▸ (height_open _ hu.isOpen_compl).isClosed_compl⟩

theorem chainable : Chainable Space := by
  have h : System coord :=
    ⟨onto, fun h _ _ he ↦ by rw [← prev_coord h, ← prev_coord h, he],
      fun h ↦ ext_tail (Eventually.of_forall h)⟩
  exact h.chainable chainable_unit

/-- A compatible metric for the taut chain formulation. -/
local instance : MetricSpace Space := metrizableSpaceMetric Space

theorem fine : FineChains Space := fine_of_chainable chainable

theorem good (t : I) : Fibre (part t : Set Space) :=
  ⟨compact_level t, level_connected t, (level_nontrivial t).coe_sort, level_nested t,
    fine.restrict (level_connected t)⟩

end TopologyByExample.ArcFibres
