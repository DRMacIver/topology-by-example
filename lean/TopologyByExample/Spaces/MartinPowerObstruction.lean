/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerGroup
public import TopologyByExample.Spaces.SplitPowerStudy
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Excluding compatible topological group laws on powers

A projection from a power onto one factor is open. For a separable
first countable compact Hausdorff factor a compatible group law on
the power would therefore force the factor to be metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

theorem power_group {X I : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [SeparableSpace X] [FirstCountableTopology X] [Nonempty I]
    [h : AdmitsTopologicalGroupStructure (I → X)] : MetrizableSpace X := by
  obtain ⟨_, _⟩ := h.out
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let i := Classical.arbitrary I
  have : SecondCountableTopology X := group_image (p := fun z : I → X ↦ z i)
    (continuous_apply i) (isOpenMap_eval i) (fun x ↦ ⟨fun _ ↦ x, rfl⟩) hc hd
    (fun _ _ ↦ IsGδ.singleton _)
  infer_instance

theorem split_no_group (A : SplitSet) (I : Type) [Nonempty I] :
    ¬AdmitsTopologicalGroupStructure (I → A.Point) := by
  intro _
  have := separableSpace A.oscillates
  have : FirstCountableTopology A.Point :=
    ⟨fun p ↦ (nhds_basis_N p).isCountablyGenerated⟩
  exact not_metrizableSpace A.uncountable (power_group (I := I))

end TopologyByExample.MartinPower
