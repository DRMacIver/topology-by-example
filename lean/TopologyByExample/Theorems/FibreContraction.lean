/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreObstruction

/-!
# Separated fibres prevent global contraction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FibreHomotopy

noncomputable section

open scoped unitInterval

variable {X Y ι : Type*} [TopologicalSpace X] [T2Space X]
    [MetricSpace Y] [SecondCountableTopology Y] {l : Filter ι} [CountableInterFilter l]
    {r : X → Y} {a : ι → Y}

/-- A nullhomotopy of the identity would map two different fibres to
one point while preserving both. -/
theorem no_contraction [l.NeBot] (hr : Continuous r) (ht : Thin r)
    (hs : Saturated (fun i ↦ r ⁻¹' {a i}) l)
    (hn : ∀ᶠ i in l, (r ⁻¹' {a i}).Nontrivial) (ha : ∀ i, ∀ᶠ j in l, a i ≠ a j) :
    ¬ ContractibleSpace X := by
  intro h
  obtain ⟨z, ⟨H⟩⟩ := id_nullhomotopic X
  have hv := stays hr ht hs hn H.toContinuousMap H.map_zero_left
  have hu : ∀ᶠ i in l, r z = a i := by
    filter_upwards [hv, hn] with i hi ni
    obtain ⟨x, hx⟩ := ni.nonempty
    exact (congrArg r (H.map_one_left x).symm).trans (hi 1 x hx)
  obtain ⟨i, hi⟩ := hu.exists
  obtain ⟨j, hj, he⟩ := (hu.and (ha i)).exists
  exact he (hi.symm.trans hj)

end

end TopologyByExample.FibreHomotopy
